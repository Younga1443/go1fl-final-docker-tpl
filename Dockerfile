FROM registry.yandexcloud.net/crp9b8q3fv2ihqmah34i/golang:1.27.1

WORKDIR /app

COPY go.mod go.sum ./

RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o /app/parcel .

CMD ["/app/parcel"]