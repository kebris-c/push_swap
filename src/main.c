/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   main.c                                             :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: kebris-c <kebris-c@student.42madrid.c      +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/10/05 13:10:31 by kebris-c          #+#    #+#             */
/*   Updated: 2025/10/20 23:01:35 by kebris-c         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"
/*
static void	db_nodes_stack(t_stack *s, t_bool values, t_bool keep)
{
	t_node	*curr;
	int		n_nodes;

	n_nodes = 0;
	curr = s->head;
	while (curr)
	{
		printf("\tnode(%d):\tind= %d", n_nodes++, curr->ind);
		if (values)
		{
			if (keep)
				printf("\tval= %d\tkeep= %d\n", curr->val, curr->keep);
			else
				printf("\tval= %d\n", curr->val);
		}
		else
			if (keep)
				printf("\tkeep= %d\n", curr->keep);
		if ((n_nodes % 2) == 0)
			printf("\n");
		else
			printf("\t|\t");
		curr = curr->next;
	}
}

void	ft_debugger(t_stack *a, t_stack *b, t_bool values, t_bool keep)
{
	printf("\nStack A:\n");
	db_nodes_stack(a, values, keep);
	printf("\tMax index: %d\n", a->max_ind);
	printf("\tTotal of nodes: %d\n\n", b->size);
	printf("\nStack B:\n");
	db_nodes_stack(b, values, keep);
	printf("\n\tMax index: %d\n", b->max_ind);
	printf("\tTotal of nodes: %d\n", b->size);
	printf("------------------------------------------------------------\n");
	printf("------------------------------------------------------------\n\n");
}*/

int	err_msg(void)
{
	ft_putstr_fd("Error\n", 2);
	return (EXIT_FAILURE);
}

int	main(int argc, char **argv)
{
	t_stack	*a;
	t_stack	*b;
	int		exit_flag;

	if (argc <= 1)
		return (EXIT_SUCCESS);
	a = stack_new();
	if (!a)
		return (err_msg());
	if (parse_argv(argc, argv, &a) == EXIT_FAILURE)
		return (free_stack(a), err_msg());
	if (is_sorted(a))
		return (free_stack(a), EXIT_SUCCESS);
	b = stack_new();
	if (!b)
		return (free_stack(a), err_msg());
	if (a->size <= 5)
		exit_flag = simple_push_swap(a, b, a->size);
	else
		exit_flag = push_swap(a, b, a->size);
	if (exit_flag == EXIT_FAILURE)
		return (free_stack(a), free_stack(b), err_msg());
	return (free_stack(a), free_stack(b), exit_flag);
}
