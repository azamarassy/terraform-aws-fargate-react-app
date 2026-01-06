FROM node:18

# 作業ディレクトリ設定
WORKDIR /app

# パッケージインストール
COPY package*.json ./
RUN npm install

# アプリケーションコードをコピー
COPY . .

# アプリが使用するポートを開放
EXPOSE 3000

# アプリ起動コマンド
CMD ["npm", "start"]
