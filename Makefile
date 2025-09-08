GOOGLECHROMEBIN 	:=
ifeq ($(OS),Windows_NT)
	# not tested on Windows yet
	GOOGLECHROMEBIN = chrome.exe
else
	UNAME_S := $(shell uname -s)
	ifeq ($(UNAME_S),Linux)
		# new command not yet tested on Linux; had to add "=" in flags for macOS
		GOOGLECHROMEBIN = google-chrome
	endif
	ifeq ($(UNAME_S),Darwin)
		GOOGLECHROMEBIN = /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome
	endif
endif

install:
	pnpm run registry:login
	pnpm install

.PHONY: install

clean:
	pnpm clean:bundle
	pnpm clean:turbo

.PHONY: clean

test:
	pnpm test:run

build:
	pnpm build

bump:
	pnpm bump-version

pack: 
	$(GOOGLECHROMEBIN) --pack-extension=./dist/ --pack-extension-key=./dist.pem
	mv dist.crx release/dist.crx

release: build pack

auto: clean bump release
	
.PHONY: build bump pack release auto
