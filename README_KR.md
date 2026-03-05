# abcd.com 자산 대여 플랫폼 스타터

이 압축파일은 **EC2(Ubuntu 22.04) + RDS(MySQL) + Spring Boot(Java 17) + React(Vite) + Nginx** 기준의 최소 실행 예제입니다.

## 구성
- `backend/` : Spring Boot API
- `frontend/` : React(Vite) UI
- `deploy/` : Nginx / systemd / 배포 스크립트 예시

## 로컬 실행
### Backend
```bash
cd backend
mvn spring-boot:run
```

### Frontend
```bash
cd frontend
npm install
npm run dev
```

## 환경변수
Backend는 아래 환경변수를 사용합니다.
- `DB_URL`
- `DB_USERNAME`
- `DB_PASSWORD`
- `SERVER_PORT` (선택, 기본 8080)

예시:
```bash
export DB_URL=jdbc:mysql://your-rds-endpoint:3306/assetdb?useSSL=false&serverTimezone=Asia/Seoul&characterEncoding=UTF-8
export DB_USERNAME=assetuser
export DB_PASSWORD=change_me
export SERVER_PORT=8080
```

## API
- `GET /api/assets`
- `POST /api/assets`
- `PATCH /api/assets/{id}/checkout`
- `PATCH /api/assets/{id}/return`

## SQL
```sql
CREATE DATABASE IF NOT EXISTS assetdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER IF NOT EXISTS 'assetuser'@'%' IDENTIFIED BY 'change_me';
GRANT ALL PRIVILEGES ON assetdb.* TO 'assetuser'@'%';
FLUSH PRIVILEGES;
```
