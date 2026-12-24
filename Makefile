NAME=libasm.a
AS=nasm
ASFLAGS= -f elf64 -g

SRC_F=src/
SRCS=(wildcard * .s)

OBJ_F=obj/
OBJS=(SRCS: .s=.o)
OBJ_PREP=$(addprefix $(OBJ_F), $(OBJS))

all: $(NAME)

$(NAME): $(OBJ_PREP)
	ar -rcs $@ $(OBJ_PREP)

$(OBJ_F)%.o: %.s
	mkdir -p $(@D)
	$(AS) $(ASFLAGS) $< -o $@

clean:
	rm -rf $(OBJ_F)

fclean: clean
	rm -f $(NAME)

re: fclean all

.PHONY all clean fclean re
