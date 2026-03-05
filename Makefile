# Makefile for production server automation

setup:
	bash scripts/server-setup.sh

ssh-secure:
	bash scripts/ssh-hardening.sh

firewall:
	bash scripts/firewall-setup.sh

backup:
	bash scripts/backup.sh

test:
	bats tests

all: setup ssh-secure firewall