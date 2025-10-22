# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: kebris-c <kebris-c@student.42madrid.c      +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/09/08 13:07:54 by kebris-c          #+#    #+#              #
#    Updated: 2025/10/22 20:35:53 by kebris-c         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

.DEFAULT_GOAL := all

.PHONY: all bonus clean fclean re re_bonus setup help norm leaks leaks_bonus \
	debugger debugger_bonus re_dbg re_dbg_bonus leaks_dbg leaks_b_dbg rigor \
	rigor_bonus re_rigor re_rigor_bonus

SHELL := /bin/bash

# 📚 Basic project variables
#	Notes:
#		P = PROJECT ; B = BONUS ; N = NAME of it's library *.a
#
PROJECT		= push_swap
P_BONUS		= $(PROJECT)_bonus
P_RIGOR		= $(PROJECT)_rigor
P_B_RIGOR	= $(PROJECT)_rigor_bonus
P_DBG		= $(PROJECT)_dbg
P_B_DBG		= $(PROJECT)_dbg_bonus

NAME		= $(PROJECT).a
N_BONUS		= $(P_BONUS).a
N_RIGOR		= $(P_RIGOR).a
N_B_RIGOR	= $(P_B_RIGOR).a
N_DBG		= $(P_DBG).a
N_B_DBG		= $(P_B_DBG).a

# 🔧 Compiler and flags
#
CC			= cc
CFLAGS		= -Wall -Wextra -Werror
CEXTRAFLAGS	= \
			$(CFLAGS) \
			-MMD \
			-MP \
			-std=c17 \
			-Wpedantic \
			-Wconversion \
			-Wsign-conversion \
			-Wshadow \
			-Wstrict-prototypes \
			-Wpointer-arith \
			-Wcast-align \
			-Wunreachable-code \
			-Winit-self \
			-Wswitch-enum \
			-Wfloat-equal \
			-Wformat=2 \
			-Wmissing-prototypes \
			-Wmissing-declarations \
			-Wdouble-promotion \
			-Wundef \
			-Wbad-function-cast \
			-Winline -Wvla \
			-Wno-unused-parameter \
			-Wno-missing-field-initializers \
			-fstrict-aliasing \
			-fstack-protector-strong \
			-D_FORTIFY_SOURCE=2 \
			-g3 \
			-O0

# 🔨 Tools
#
AR      = ar rcs
RM      = rm -rf
NORM    = norminette
CP      = cp -r
LS		= ls -l

# 📂 Fast path variables / dirs
#
SRC_DIR		= src/
INCL_DIR	= include/
OBJS_DIR	= objs/
DEPS_DIR	= deps/
# If there is bonus
#
BONUS_DIR		= bonus/
B_SRC_DIR		= bonus/src/
B_INCL_DIR		= bonus/include/
B_OBJS_DIR		= bonus/objs/
B_DEPS_DIR		= bonus/deps/
# If there is Libft
#
LIB_DIR			= libft/
L_SRC_DIR		= libft/src/
L_INCL_DIR		= libft/include/
L_OBJS_DIR		= libft/objs/
L_DEPS_DIR		= libft/deps/

# 🎯 Sources, Objects and Deps	! Remember to update the list wvery project
#
SRCS	= cache.c \
		  ft_abs.c \
		  ft_get_base.c \
		  ft_qsort.c \
		  ft_strtoll.c \
		  normalize_index.c \
		  simple_push_swap.c \
		  calc_cost.c \
		  ft_base_pos.c \
		  ft_max.c \
		  ft_safe_atoi.c \
		  lis.c \
		  parse_argv.c \
		  stack_tools1.c \
		  stack_tools2.c \
		  stack_tools3.c \
		  stack_tools4.c \
		  find_pos_calc_cost.c \
		  ft_cmp_int.c \
		  ft_pswap.c \
		  ft_sswap.c \
		  main.c \
		  push_swap.c
OBJS	= $(patsubst %.c,$(OBJS_DIR)%.o,$(SRCS))
DEPS	= $(patsubst $(OBJS_DIR)%.o,$(DEPS_DIR)%.d,$(OBJS))
# And if there is bonus...
#
B_SRCS	= $(SRCS)
B_OBJS	= $(patsubst %.c,$(B_OBJS_DIR)%.o,$(B_SRCS))
B_DEPS	= $(patsubst $(B_OBJS_DIR)%.o,$(B_DEPS_DIR)%.d,$(B_OBJS))

# 📄 Headers. First, we need to check if there is a libft dir
#
HAS_LIBFT = $(shell \
    if [ -d libft ]; then \
        echo yes; \
    else \
        echo no; \
    fi)
HEADERS = -I$(INCL_DIR)
ifeq ($(HAS_LIBFT),yes)
    HEADERS += -I$(L_INCL_DIR)
endif

# ------------------------------------------------ #
#    COMPILE COMMANDS 			                   #
# ------------------------------------------------ #
#	Notes:
#		$(1) == flags	$(2) == Dependency (library *.a)	$(3) == Executable Name
#	
define COMPILE_PROJECT
	@if [ -d $(LIB_DIR) ]; then \
		$(CC) $(1) $(2) -L$(LIB_DIR) -lft -o $(3); \
	else \
		$(CC) $(1) $(2) -o $(3); \
	fi
endef

# ------------------------------------------------ #
#  Setup rule: normalize project structure         #
# ------------------------------------------------ #

setup:
	@mkdir -p $(SRC_DIR) $(INCL_DIR) $(OBJS_DIR) $(DEPS_DIR)
	@if [ -d $(BONUS_DIR) ]; then \
		mkdir -p $(B_SRC_DIR) $(B_INCL_DIR) $(B_OBJS_DIR) $(B_DEPS_DIR); \
		find . -maxdepth 1 -name "*_bonus.c" ! -path "./$(B_SRC_DIR)*" -exec mv -n {} $(B_SRC_DIR)/ \;; \
		find . -maxdepth 1 -name "*_bonus.h" ! -path "./$(B_INCL_DIR)*" -exec mv -n {} $(B_INCL_DIR)/ \;; \
		find . -maxdepth 1 -name "*_bonus.o" ! -path "./$(B_OBJS_DIR)*" -exec mv -n {} $(B_OBJS_DIR)/ \;; \
		find . -maxdepth 1 -name "*_bonus.d" ! -path "./$(B_DEPS_DIR)*" -exec mv -n {} $(B_DEPS_DIR)/ \;; \
	fi
	@find . -maxdepth 1 -name "*.c" ! -path "./$(SRC_DIR)*" -exec mv -n {} $(SRC_DIR)/ \;
	@find . -maxdepth 1 -name "*.h" ! -path "./$(INCL_DIR)*" -exec mv -n {} $(INCL_DIR)/ \;
	@find . -maxdepth 1 -name "*.o" ! -path "./$(OBJS_DIR)*" -exec mv -n {} $(OBJS_DIR)/ \;
	@find . -maxdepth 1 -name "*.d" ! -path "./$(DEPS_DIR)*" -exec mv -n {} $(DEPS_DIR)/ \;

# ------------------------------------------------ #
#  Help rule: Be user-friendly			           #
# ------------------------------------------------ #
# Make sure this rule is updated with correct data
#
help:
	@echo ""
	@echo "==================== HELP ===================="
	@echo ""
	@echo "📦 Basic build:"
	@echo "  all             -> build $(NAME) and $(PROJECT) (default)"
	@echo "  bonus           -> build $(N_BONUS) and $(P_BONUS)"
	@echo "  debugger        -> build $(N_DBG) and $(P_DBG)"
	@echo "  debugger_bonus  -> build $(N_B_DBG) and $(P_B_DBG)"
	@echo ""
	@echo "🧹 Cleaning:"
	@echo "  clean           -> remove .o and .d files"
	@echo "  fclean          -> clean + remove binaries and .a"
	@echo "  re              -> full rebuild (fclean + all)"
	@echo "  re_bonus        -> full rebuild (fclean + bonus)"
	@echo "  re_rigor        -> full rebuild (fclean + rigor)"
	@echo "  re_rigor_bonus  -> full rebuild (fclean + rigor_bonus)"
	@echo "  re_dbg          -> full rebuild (fclean + debugger)"
	@echo "  re_dbg_bonus    -> full rebuild (fclean + debugger_bonus)"
	@echo ""
	@echo "⚙️  Compilation modes:"
	@echo "  rigor           -> compile with strict flags"
	@echo "  rigor_bonus     -> strict compile for bonus"
	@echo ""
	@echo "🧠 Analysis & tools:"
	@echo "  norm            -> run norminette"
	@echo "  leaks           -> valgrind main project"
	@echo "  leaks_bonus     -> valgrind bonus"
	@echo "  leaks_dbg       -> valgrind debug build"
	@echo "  leaks_b_dbg     -> valgrind bonus debug build"
	@echo ""
	@echo "📁 Project setup:"
	@echo "  setup           -> create normalized folder structure"
	@echo ""
	@echo "==============================================="
	@echo ""

-include $(DEPS)
-include $(B_DEPS)

#------------------------------------------------#
#   BASIC RULES / LIBRARY COMMANDS               #
#------------------------------------------------#

#	Basic options
#
all: $(PROJECT)

bonus: setup $(N_BONUS) $(P_BONUS)

rigor: setup $(N_RIGOR) $(P_RIGOR)

rigor_bonus: setup $(N_B_RIGOR) $(P_B_RIGOR)

debugger: setup $(N_DBG) $(P_DBG)

debugger_bonus: setup $(N_B_DBG) $(P_B_DBG)

#	Headers compilers
#
$(NAME): $(OBJS) | setup
	@if [ ! -f $(NAME) ] || [ $(NAME) -ot $? ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(MAKE) -C $(LIB_DIR); \
		fi; \
		$(AR) $(NAME) $(OBJS); \
		echo "✅ $(NAME) built with main sources"; \
	else \
		echo "⏩ $(NAME) already up to date"; \
	fi

$(N_BONUS): $(B_OBJS) | setup
	@if [ ! -f $(N_BONUS) ] || [ $(N_BONUS) -ot $? ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(MAKE) -C $(LIB_DIR); \
		fi; \
		$(AR) $(N_BONUS) $(B_OBJS); \
		echo "✅ $(N_BONUS) built with bonus sources"; \
	else \
		echo "⏩ $(N_BONUS) already up to date"; \
	fi

$(N_RIGOR): $(OBJS) | setup
	@if [ ! -f $(N_RIGOR) ] || [ $(N_RIGOR) -ot $? ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(MAKE) -C $(LIB_DIR); \
		fi; \
		$(AR) $(N_RIGOR) $(OBJS); \
		echo "✅ $(N_RIGOR) built with main sources"; \
	else \
		echo "⏩ $(N_RIGOR) already up to date"; \
	fi

$(N_B_RIGOR): $(B_OBJS) | setup
	@if [ ! -f $(N_B_RIGOR) ] || [ $(N_B_RIGOR) -ot $? ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(MAKE) -C $(LIB_DIR); \
		fi; \
		$(AR) $(N_B_RIGOR) $(OBJS); \
		echo "✅ $(N_B_RIGOR) built with bonus sources"; \
	else \
		echo "⏩ $(N_B_RIGOR) already up to date"; \
	fi

$(N_DBG): $(OBJS) | setup
	@if [ ! -f $(N_DBG) ] || [ $(N_DBG) -ot $? ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(MAKE) -C $(LIB_DIR); \
		fi; \
		$(AR) $(N_DBG) $(OBJS); \
		echo "✅ $(N_DBG) built with main sources"; \
	else \
		echo "⏩ $(N_DBG) already up to date"; \
	fi

$(N_B_DBG): $(B_OBJS) | setup
	@if [ ! -f $(N_B_DBG) ] || [ $(N_B_DBG) -ot $? ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(MAKE) -C $(LIB_DIR); \
		fi; \
		$(AR) $(N_B_DBG) $(OBJS); \
		echo "✅ $(N_B_DBG) built with bonus sources"; \
	else \
		echo "⏩ $(N_B_DBG) already up to date"; \
	fi

#	Objects & bonus objects Compilers
#
$(OBJS_DIR)%.o: $(SRC_DIR)%.c | setup
	@echo "🔨 Compiling $<..."
	@if [ -d $(LIB_DIR) ]; then \
		$(MAKE) -C $(LIB_DIR); \
	fi
	@$(CC) $(CFLAGS) -MMD -MP $(HEADERS) -c $< -o $@
	@mv $(OBJS_DIR)$*.d $(DEPS_DIR)

$(B_OBJS_DIR)%.o: $(B_SRC_DIR)%.c | setup
	@echo "🔨 Compiling bonus $<..."
	@if [ -d $(LIB_DIR) ]; then \
		$(MAKE) -C $(LIB_DIR); \
	fi
	@$(CC) $(CFLAGS) -MMD -MP $(HEADERS) -c $< -o $@
	@mv $(B_OBJS_DIR)$*.d $(B_DEPS_DIR)

#	Cleaners
#
clean:
	@$(RM) $(OBJS) $(B_OBJS) $(DEPS) $(B_DEPS)

fclean: clean
	@$(RM) $(NAME) $(N_BONUS) $(N_DBG) $(N_B_DBG) $(N_RIGOR) $(N_B_RIGOR) \
		$(PROJECT) $(P_BONUS) $(P_DBG) $(P_B_DBG) $(P_RIGOR) $(P_B_RIGOR) \
		$(OBJS_DIR) $(DEPS_DIR) $(B_OBJS_DIR) $(B_DEPS_DIR)

#	Reworks from zero
#
re: fclean all

re_bonus: fclean bonus

re_rigor: fclean rigor

re_rigor_bonus: fclean rigor_bonus

re_dbg: fclean debugger

re_dbg_bonus: fclean debugger_bonus

#------------------------------------------------#
#   PROJECT COMPILATION                          #
#------------------------------------------------#

$(PROJECT): $(NAME)
	@if [ ! -f $(PROJECT) ] || [ $(PROJECT) -ot $(NAME) ]; then \
		$(NORM) $(SRC_DIR) 2>/dev/null || exit 1; \
	fi
	$(call COMPILE_PROJECT,$(CFLAGS),$(NAME),$(PROJECT))
	@if [ -f $(PROJECT) ]; then \
		echo "✅ $(PROJECT) linked"; \
	fi

$(P_BONUS): $(N_BONUS)
	@if [ ! -f $(P_BONUS) ] || [ $(P_BONUS) -ot $(N_BONUS) ]; then \
		$(NORM) $(B_SRC_DIR) 2>/dev/null || exit 1; \
	fi
	$(call COMPILE_PROJECT,$(CFLAGS),$(N_BONUS),$(P_BONUS))
	@if [ -f $(P_BONUS) ]; then \
		echo "✅ $(P_BONUS) linked"; \
	fi

$(P_RIGOR): $(N_RIGOR)
	@if [ ! -f $(P_RIGOR) ] || [ $(P_RIGOR) -ot $(N_RIGOR) ]; then \
		$(NORM) $(SRC_DIR) 2>/dev/null || exit 1; \
	fi
	$(call COMPILE_PROJECT,$(CEXTRAFLAGS),$(N_RIGOR),$(P_RIGOR))
	@if [ -f $(P_RIGOR) ]; then \
		echo "✅ $(P_RIGOR) linked"; \
	fi

$(P_B_RIGOR): $(N_B_RIGOR)
	@if [ ! -f $(P_B_RIGOR) ] || [ $(P_B_RIGOR) -ot $(N_B_RIGOR) ]; then \
		$(NORM) $(B_SRC_DIR) 2>/dev/null || exit 1; \
	fi
	$(call COMPILE_PROJECT,$(CEXTRAFLAGS),$(N_B_RIGOR),$(P_B_RIGOR))
	@if [ -f $(P_B_RIGOR) ]; then \
		echo "✅ $(P_B_RIGOR) linked"; \
	fi

$(P_DBG): $(N_DBG)
	@if [ ! -f $(P_DBG) ] || [ $(P_DBG) -ot $(N_DBG) ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(CC) $(N_DBG) -L$(LIB_DIR) -lft -o $(P_DBG); \
		else \
			$(CC) $(N_DBG) -o $(P_DBG); \
		fi; \
		echo "✅ $(P_DBG) linked"; \
	fi

$(P_B_DBG): $(N_B_DBG)
	@if [ ! -f $(P_B_DBG) ] || [ $(P_B_DBG) -ot $(N_B_DBG) ]; then \
		if [ -d $(LIB_DIR) ]; then \
			$(CC) $(N_B_DBG) -L$(LIB_DIR) -lft -o $(P_B_DBG); \
		else \
			$(CC) $(N_B_DBG) -o $(P_B_DBG); \
		fi; \
		echo "✅ $(P_B_DBG) linked"; \
	fi

#------------------------------------------------#
#   NORMINETTE & LEAKS                           #
#------------------------------------------------#

norm:
	@if $(NORM) $(CURDIR) 2>/dev/null; then \
		exit 0; \
	else \
		exit 1; \
	fi

leaks: $(PROJECT)
	@valgrind --leak-check=full --show-leak-kinds=all ./$(PROJECT) || true

leaks_bonus: $(P_BONUS)
	@valgrind --leak-check=full --show-leak-kinds=all ./$(P_BONUS) || true

leaks_dbg: $(P_DBG)
	@valgrind --leak-check=full --show-leak-kinds=all ./$(P_DBG) || true

leaks_b_dbg: $(P_B_DBG)
	@valgrind --leak-check=full --show-leak-kinds=all ./$(P_B_DBG) || true

# Dinamic version of .PHONY
#
#.PHONY: $(filter-out $(NAME) $(PROJECT) bonus_$(PROJECT), $(MAKECMDGOALS))
