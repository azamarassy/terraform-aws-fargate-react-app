const express = require('express');
const { DynamoDBClient } = require('@aws-sdk/client-dynamodb');
const { DynamoDBDocumentClient, ScanCommand } = require('@aws-sdk/lib-dynamodb');
const { S3Client, GetObjectCommand } = require('@aws-sdk/client-s3');
const { getSignedUrl } = require('@aws-sdk/s3-request-presigner');
const helmet = require('helmet');

const app = express();
const port = process.env.PORT || 3000;

app.use(helmet()); // セキュリティ向上

// DynamoDB設定
const dynamoClient = new DynamoDBClient({ region: process.env.AWS_REGION });
const docClient = DynamoDBDocumentClient.from(dynamoClient);

// S3インスタンス作成
const s3Client = new S3Client({ region: process.env.AWS_REGION });

// 起動時にDynamoDB接続確認
(async () => {
  try {
    await docClient.send(new ScanCommand({
      TableName: process.env.DYNAMODB_TABLE_NAME,
      Limit: 1
    }));
    console.log('DynamoDB接続確認に成功しました');
  } catch (err) {
    console.error('DynamoDB接続エラー:', err.message);
    process.exit(1); // 起動中止
  }
})();

// ExpressでのCORS対応例
const cors = require('cors');
app.use(cors({
  origin: '*', // 開発時のみ * を許可。本番はフロントドメインを指定。固定ドメインがないので開発環境では*で運用
  methods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowedHeaders: ['Content-Type']
}));



app.get('/', (req, res) => {
  res.status(200).send('OK');
});


// データ取得エンドポイント
app.get('/data', async (req, res) => {
  try {
    const command = new ScanCommand({
      TableName: process.env.DYNAMODB_TABLE_NAME
    });
    const result = await docClient.send(command);
    res.json(result.Items);
  } catch (err) {
    console.error('DynamoDB取得エラー:', err.message);
    res.status(500).json({ error: 'データ取得に失敗しました' });
  }
});

// S3署名付きURL返却エンドポイント
app.get('/image/*', async (req, res) => {
  const key = req.params[0];

  console.log("バケット名:", process.env.S3_BUCKET);
  console.log("画像キー:", key);

  if (!key || typeof key !== 'string' || key.trim() === '') {
    console.warn('不正なキーが渡されました:', key);
    return res.status(400).json({ error: '無効な画像キーです' });
  }
  try {
    const expiresIn = parseInt(process.env.S3_URL_EXPIRES || '300', 10); // デフォルト300秒

    const command = new GetObjectCommand({
      Bucket: process.env.S3_BUCKET,
      Key: key,
    });

    const url = await getSignedUrl(s3Client, command, { expiresIn });

    console.log("生成された署名付きURL:", url);

    res.json({ url });
  } catch (err) {
    console.error('S3署名URL生成エラー:', err.message);
    res.status(500).json({ error: '画像URLの取得に失敗しました' });
  }
});

// 未定義ルート
app.use((req, res) => {
  res.status(404).json({ error: 'Not Found' });
});

// エラーハンドラ
app.use((err, req, res, next) => {
  console.error('予期しないエラー:', err);
  res.status(500).json({ error: 'サーバーエラーが発生しました' });
});

app.listen(port, () => console.log(`Backend running on port ${port}`));
