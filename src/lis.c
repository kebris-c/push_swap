/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   lis.c                                              :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: kebris-c <kebris-c@student.42madrid.c      +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/10/05 12:36:53 by kebris-c          #+#    #+#             */
/*   Updated: 2025/10/22 16:14:34 by kebris-c         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"

static void	try_lis(t_lis_aux *aux, t_stack *stack, t_node *curr, int size)
{
	int	i;
	int	last_ind;

	aux->lis_len = 0;
	last_ind = -1;
	i = 0;
	while (i < size && curr)
	{
		if (curr->keep)
			curr->keep = FALSE;
		if (curr->ind > last_ind)
		{
			curr->keep = TRUE;
			last_ind = curr->ind;
			aux->lis_len++;
		}
		curr = curr->next;
		if (!curr && i + 1 < size)
			curr = stack->head;
		i++;
	}
}

static void	push_lis(t_stack *a, t_stack *b, int size)
{
	t_node	*curr;

	curr = a->head;
	while (size--)
	{
		if (curr->keep == 1)
			print_rule_s(ra, a, "ra");
		else if (curr->keep == 0)
			print_rule_ab(pb, a, b, "pb");
		curr = a->head;
	}
}

static void	push_no_lis(t_stack **a, t_stack **b, int size)
{
	t_node	*curr;
	t_stack	*tmp;

	curr = (*a)->head;
	while (size--)
	{
		if (curr->keep == 0)
			print_rule_s(ra, *a, "ra");
		else if (curr->keep == 1)
			print_rule_ab(pb, *a, *b, "pb");
		curr = (*a)->head;
	}
	tmp = *a;
	*a = *b;
	*b = tmp;
}

int	find_push_lis(t_stack *a, t_stack *b, int size)
{
	t_lis_aux	aux;
	t_node		*curr;

	aux.max_length = 0;
	aux.lis_len = 0;
	aux.best_start = NULL;
	curr = a->head;
	while (curr)
	{
		try_lis(&aux, a, curr, size);
		if (aux.lis_len > aux.max_length)
		{
			aux.max_length = aux.lis_len;
			aux.best_start = curr;
		}
		curr = curr->next;
	}
	if (!aux.best_start)
		return (EXIT_FAILURE);
	try_lis(&aux, a, aux.best_start, size);
	if (aux.lis_len > (a->size / 2.5))
		push_no_lis(&a, &b, size);
	else
		push_lis(a, b, size);
	return (EXIT_SUCCESS);
}
