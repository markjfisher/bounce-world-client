# coco builds fujinet-lib from the latest main branch, not a release.

FUJINET_LIB_MAIN_REPO = https://github.com/FujiNetWIFI/fujinet-lib.git
FUJINET_LIB_MAIN_DIR  = $(CACHE_DIR)/fujinet-lib-main
FUJINET_LIB_MAIN_LIB  = $(CACHE_DIR)/fujinet-lib-coco-main
FUJINET_LIB_PATH      = $(FUJINET_LIB_MAIN_LIB)/fujinet-coco-main.lib

CFLAGS   += -I$(FUJINET_LIB_MAIN_DIR)/include -I$(FUJINET_LIB_MAIN_DIR)/bus/coco
ASFLAGS  += --asm-include-dir $(FUJINET_LIB_MAIN_DIR)/include
LIBS     += $(FUJINET_LIB_PATH)

.get_fujinet_lib:
	@if [ ! -d "$(FUJINET_LIB_MAIN_DIR)/.git" ]; then \
		git clone --depth 1 $(FUJINET_LIB_MAIN_REPO) $(FUJINET_LIB_MAIN_DIR) || exit 1; \
	fi; \
	git -C $(FUJINET_LIB_MAIN_DIR) fetch --depth 1 origin main || exit 1; \
	git -C $(FUJINET_LIB_MAIN_DIR) reset -q --hard FETCH_HEAD || exit 1; \
	env -u MAKEFLAGS -u MFLAGS make --no-print-directory -C $(FUJINET_LIB_MAIN_DIR) coco/r2r || exit 1; \
	mkdir -p $(FUJINET_LIB_MAIN_LIB); \
	cp $(FUJINET_LIB_MAIN_DIR)/r2r/coco/libfujinet.coco.a $(FUJINET_LIB_MAIN_LIB)/libfujinet-coco-main.lib.a; \
	cp $(FUJINET_LIB_MAIN_DIR)/r2r/coco/libfujinet.coco.a $(FUJINET_LIB_PATH)

ALL_TASKS += .get_fujinet_lib
