# Notes

## GET /users

- Status `200`, `Content-Type: application/json; charset=utf-8`
- Body is a JSON list of **10** users
- Nested objects: `address`, `company`; nested twice: `address.geo`
- No field is null or absent in the real data; `website` is the only one treated as optional

### User

| field    | JSON type | Dart type                                | nullable? |
|----------|-----------|------------------------------------------|-----------|
| id       | number    | int                                      | no        |
| name     | string    | String                                   | no        |
| username | string    | String                                   | no        |
| email    | string    | String                                   | no        |
| address  | object    | Address                                  | no        |
| phone    | string    | String                                   | no        |
| website  | string    | String?                                  | yes       |
| company  | object    | ({String name, String catchPhrase})      | no        |

### Address

| field   | JSON type | Dart type | nullable? |
|---------|-----------|-----------|-----------|
| street  | string    | String    | no        |
| suite   | string    | String    | no        |
| city    | string    | String    | no        |
| zipcode | string    | String    | no        |
| geo     | object    | Geo       | no        |

### Geo

| field | JSON type | Dart type | nullable? |
|-------|-----------|-----------|-----------|
| lat   | string    | double    | no        |
| lng   | string    | double    | no        |

### Company

| field       | JSON type | Dart type | nullable? |
|-------------|-----------|-----------|-----------|
| name        | string    | String    | no        |
| catchPhrase | string    | String    | no        |
| bs          | string    | not used  | no        |

## Other requests

- `GET /users/999` → `404`, body `{}`
- `POST /users` with `Content-Type: application/json` → `201`, the body sent back plus `"id": 11`
- `GET /users?id=3` → `200`, a list with one user, not an object

## No network

| test                  | time to Offline view |
|-----------------------|----------------------|
| Airplane mode         |                      |
| Wi-Fi with no internet|                      |
