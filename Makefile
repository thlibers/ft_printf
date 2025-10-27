
CC = cc
CFLAGS = -Wall -Wextra -Werror
CFLAGS += -g
RM = rm -f

NAME = libftprintf.a

SOURCES =    ft_printf.c\
            utils.c\
            utils2.c

OBJETS = $(SOURCES:%.c=%.o)

all : $(NAME)

$(NAME):  $(OBJETS)
	ar rcs $@ $^

%.o: %.c 
	$(CC) $(CFLAGS) -o $@ -c $<

clean :
	$(RM) $(OBJETS)

fclean : clean
	$(RM) $(NAME)

re : fclean all

.PHONY: all clean fclean re