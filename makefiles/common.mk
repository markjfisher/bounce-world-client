# until there is a fujinet-lib release for pmd85
# manually copy and unzip the pmd85 library files into _libs/4.7.4-pmd85
ifeq ($(filter $(CURRENT_TARGET),pmd85 msdos coco),)
-include ./makefiles/fujinet-lib.mk
endif

ifeq ($(CURRENT_TARGET),coco)
-include ./makefiles/fujinet-lib-coco-main.mk
endif

# msdos uses fujinet-lib-experimental cloned from git (no stable release yet)
ifeq ($(CURRENT_TARGET),msdos)
-include ./makefiles/fujinet-lib-msdos.mk
endif

VERSION_FILE := src/version.txt
ifeq (,$(wildcard $(VERSION_FILE)))
VERSION_FILE =
VERSION_STRING =
else
VERSION_STRING := $(file < $(VERSION_FILE))
endif

