import React, { useEffect, useState } from 'react';

// 【ItemCard コンポーネント】
const ItemCard = ({ item }) => {
    // 説明文のスタイル
    const descriptionStyle = {
        fontSize: '0.75rem',
        color: '#6b7280',
        marginTop: '0.25rem',
        overflow: 'hidden',
        height: '2.25rem', // 2行分の高さを固定（line-clampの代替）
    };

    return (
        // カード全体のスタイル: 幅、マージン、中央寄せ、枠線
        <div key={item.id} style={{
            margin: '20px', 
            padding: '10px',
            border: '1px solid #ccc',
            borderRadius: '5px',
            width: '200px',
            textAlign: 'center',
            backgroundColor: '#fff',
        }}>
            
            {/* 画像コンテナ: 幅、高さ固定 */}
            <div style={{
                width: '100%',
                height: '160px',
                marginBottom: '10px',
                overflow: 'hidden',
            }}>
                 <img 
                     src={item.imageUrl || "https://placehold.co/200x160/cccccc/333333?text=No+Image"} 
                     alt={item.title || "商品画像"} 
                     style={{
                         width: '100%',
                         height: '100%',
                         objectFit: 'cover', // 画像をコンテナに合わせる
                     }}
                     onError={(e) => { e.target.onerror = null; e.target.src = "https://placehold.co/200x160/cccccc/333333?text=Image+Load+Error" }}
                 />
            </div>
            
            {/* タイトル */}
            <h3 style={{
                fontSize: '1.125rem',
                fontWeight: '600',
                color: '#333',
                overflow: 'hidden',
                whiteSpace: 'nowrap',
                textOverflow: 'ellipsis',
            }}>{item.title || 'タイトルなし'}</h3>
            
            {/* 価格 */}
            {item.price && <p style={{
                fontSize: '0.875rem',
                color: 'green',
            }}>¥{item.price.toLocaleString()}</p>}
            
            {/* 説明文 */}
            {item.description && <p style={descriptionStyle}>{item.description}</p>}
        </div>
    );
};


const App = () => {
    const [items, setItems] = useState([]);
    const [error, setError] = useState(null);
    const [isLoading, setIsLoading] = useState(true);

    useEffect(() => {
        const fetchItems = async () => {
            let API_BASE_URL = process.env.REACT_APP_API_URL;
            
            if (API_BASE_URL && API_BASE_URL.endsWith('/')) {
                API_BASE_URL = API_BASE_URL.slice(0, -1);
            }
            
            // DEBUG: API_BASE_URL の値の最終確認
            console.log("DEBUG: 最終的な API_BASE_URL:", API_BASE_URL);

            if (!API_BASE_URL || API_BASE_URL === 'http:' || API_BASE_URL === 'http:/') {
                const debugMessage = "API_BASE_URLが正しく設定されていません。現在の値: " + (API_BASE_URL || "未定義");
                setError(debugMessage);
                setIsLoading(false);
                console.error("致命的な設定エラー:", debugMessage);
                return;
            }

            try {
                // 1. データ取得
                const res = await fetch(`${API_BASE_URL}/data`);
                if (!res.ok) throw new Error(`データ取得に失敗しました: ${res.status}`);
                const data = await res.json();
                
                // 2. 画像URL取得を並行処理
                const withImages = await Promise.all(data.map(async item => {
                    if (!item.image_key) return { ...item, imageUrl: null };

                    try {
                        const imgRes = await fetch(`${API_BASE_URL}/image/${item.image_key}`);
                        if (!imgRes.ok) throw new Error('画像URL取得失敗');
                        const { url } = await imgRes.json();
                        return { ...item, imageUrl: url };
                    } catch (err) {
                        console.error("画像取得エラー:", err);
                        return { ...item, imageUrl: null };
                    }
                }));

                setItems(withImages);
            } catch (err) {
                console.error("データ読み込み全体のエラー:", err);
                setError(`データ読み込みに失敗しました: ${err.message}`);
            } finally {
                setIsLoading(false);
            }
        };

        fetchItems();
    }, []);

    // DynamoDBの属性として "title" を使用し、画像URLが存在するアイテムのみフィルタリング
    const filteredItems = items.filter(item => item.title && item.imageUrl); 

    return (
        // 全体を中央寄せ
        <div style={{ textAlign: 'center', padding: '20px' }}>
            
            <header style={{ marginBottom: '20px' }}>
                <h1 style={{ 
                    fontSize: '24px', 
                    fontWeight: 'bold', 
                    borderBottom: '1px solid #ccc', 
                    paddingBottom: '10px' 
                }}>商品カタログ一覧</h1>
            </header>

            {/* エラー表示 */}
            {error && <p style={{ color: 'red', margin: '20px 0' }}>{error}</p>}
            
            {/* ローディング中は isLoading を確認 */}
            {isLoading && !error && (
                 <p style={{ color: '#666' }}>データを読み込み中...</p>
            )}

            {/* データなし表示 */}
            {!isLoading && filteredItems.length === 0 && !error && (
                <p style={{ color: '#666' }}>表示できる商品がありません。DynamoDBにデータが存在し、S3に画像がアップロードされているか確認してください。</p>
            )}

            {/* 商品カードのコンテナ (Flexboxで中央寄せ) */}
            <div style={{
                display: 'flex', 
                flexWrap: 'wrap', 
                justifyContent: 'center', 
                maxWidth: '1200px',
                margin: '0 auto',
            }}>
                {/* ItemCardを使用 */}
                {filteredItems.map(item => (
                    <ItemCard key={item.id} item={item} />
                ))}
            </div>
        </div>
    );
}

export default App;