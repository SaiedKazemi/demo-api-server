URL := http://localhost:5000/v1.0
run:
	swag init -g server.go
	go run server.go

test:
	@echo status
	curl -s "$(URL)/status" | jq .
	@echo
	@echo create a user
	curl -s -X POST $(URL)/users -H "Content-Type: application/json" -d '{"name":"Alice"}' | jq .
	@echo
	@echo get all users
	curl -s $(URL)/users | jq .
	@echo
	@echo get user by id
	curl -s $(URL)/users?id=1 | jq .
	@echo
	@echo update user name
	curl -s -X PATCH "$(URL)/users?id=1" -H "Content-Type: application/json" -d '{"name":"Mark"}' | jq .
	@echo
	@echo get all users
	curl -s $(URL)/users | jq .
	@echo
	@echo delete user
	curl -s -X DELETE "$(URL)/users?id=1" | jq .
	@echo
	@echo get all users
	curl -s $(URL)/users | jq .
	@echo
