local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local d = ls.dynamic_node
local sn = ls.snippet_node
local fmt = require("luasnip.extras.fmt").fmt

local function project_name()
	local cwd = vim.fn.getcwd()
	return vim.fn.fnamemodify(cwd, ":t")
end

return {
	s(
		"makec",
		fmt(
			[[
CFLAGS := -Isrc -MMD -MP
LDFLAGS := {}

TARGET = build/{}

TARGET_SRC := $(shell find src -name "*.c")
TARGET_OBJ := $(patsubst src/%.c, build/%.o, $(TARGET_SRC))
TARGET_DEP := $(patsubst build/%.o, build/%.d, $(TARGET_OBJ))

all: build $(TARGET)

build:
	mkdir -p $(sort $(dir $(TARGET_OBJ)))

$(TARGET): $(TARGET_OBJ)
	$(CC) $(LDFLAGS) $(TARGET_OBJ) -o $@

-include $(TARGET_DEP)

build/%.o: src/%.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf build

.PHONY: build clean
]],
			{
				i(1),
				d(2, function()
					return sn(nil, t(project_name()))
				end, {}),
			}
		)
	),
}
