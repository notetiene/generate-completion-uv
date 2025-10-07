# -*- mode: makefile -*-
# vim:ft=make:

OUTPUT_DIR = .
BASH_DEBUG_PREFACE ?= "In uv bash completion setup"
BASH_OUTPUT_FILENAME ?= uv-completion-setup.bash
ZSH_DEBUG_PREFACE ?= "In uv zsh completion setup"
ZSH_OUTPUT_FILENAME ?= uv-completion-setup.zsh

.PHONY : all
all : bash-completion zsh-completion

#
.PHONY : preamble-bash-completion
preamble-bash-completion:
	@echo Creating uv/uvx bash completion setup script
	@/bin/echo -e "# -*- mode: sh; sh-shell: bash -*-\\n\
# vim:ft=sh:\\n\
\\n\
# /bin/echo -e '$(BASH_DEBUG_PREFACE)'" > $(OUTPUT_DIR)/$(BASH_OUTPUT_FILENAME)

.PHONY : bash-completion
bash-completion : preamble-bash-completion uv-bash-completion uvx-bash-completion

.PHONY : uv-bash-completion
uv-bash-completion:
	@echo Adding uv bash completion
	@uv generate-shell-completion bash >> $(OUTPUT_DIR)/$(BASH_OUTPUT_FILENAME)

.PHONY : uvx-bash-completion
uvx-bash-completion:
	@echo Adding uvx bash completion
	@uvx --generate-shell-completion bash >> $(OUTPUT_DIR)/$(BASH_OUTPUT_FILENAME)

#
.PHONY : zsh-completion
zsh-completion : preamble-zsh-completion uv-zsh-completion uvx-zsh-completion

.PHONY : preamble-zsh-completion
preamble-zsh-completion:
	@echo Creating uv/uvx ZSH completion setup script
	@/bin/echo -e "# -*- mode: sh; sh-shell: zsh -*-\\n\
# vim:ft=sh:\\n\
\\n\
# /bin/echo -e '$(ZSH_DEBUG_PREFACE)'" > $(OUTPUT_DIR)/$(ZSH_OUTPUT_FILENAME)

.PHONY : uv-zsh-completion
uv-zsh-completion :
	@echo Adding uv ZSH completion
	@uv generate-shell-completion zsh >> $(OUTPUT_DIR)/$(ZSH_OUTPUT_FILENAME)

.PHONY : uvx-zsh-completion
uvx-zsh-completion :
	@echo Adding uvx ZSH completion
	@uvx --generate-shell-completion zsh >> $(OUTPUT_DIR)/$(ZSH_OUTPUT_FILENAME)

.PHONY : clean
clean :
	rm -f $(OUTPUT_DIR)/$(BASH_OUTPUT_FILENAME)
	rm -f $(OUTPUT_DIR)/$(ZSH_OUTPUT_FILENAME)
