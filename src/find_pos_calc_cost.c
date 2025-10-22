/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   find_pos_calc_cost.c                               :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: kebris-c <kebris-c@student.42madrid.c      +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/10/05 12:43:49 by kebris-c          #+#    #+#             */
/*   Updated: 2025/10/20 23:14:18 by kebris-c         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"

static int	highest_node_pos(t_stack *s, t_pos_cache *cache)
{
	t_node	*curr;
	int		pos;

	pos = 0;
	curr = s->head;
	while (curr)
	{
		if (curr->ind > pos)
			pos = get_pos_from_cache(cache, curr->ind);
		curr = curr->next;
	}
	return (pos);
}

t_move	find_pos_calc_cost(t_node *node_b, t_stack *a, t_stack *b, t_caches c)
{
	t_move	move;
	int		target_ind;
	int		i;

	if (!node_b || !a || !b || !c.cache_a || !c.cache_b)
		return (ft_bzero(&move, sizeof(move)), move);
	move.node = node_b;
	target_ind = (move.node->ind + 1) % (a->max_ind + 1);
	i = 0;
	while (get_pos_from_cache(c.cache_a, target_ind) == -1 \
			&& i++ < a->max_ind + 1)
		target_ind = (target_ind + 1) % (a->max_ind + 1);
	if (i >= a->max_ind + 1)
		target_ind = highest_node_pos(a, c.cache_a);
	move.pos_a = get_pos_from_cache(c.cache_a, target_ind);
	if (move.pos_a == -1)
		move.pos_a = 0;
	calc_cost(move.pos_a, a->size, &move, 'a');
	move.pos_b = get_pos_from_cache(c.cache_b, move.node->ind);
	if (move.pos_b == -1)
		move.pos_b = 0;
	calc_cost(move.pos_b, b->size, &move, 'b');
	move.total_cost = ft_abs(move.cost_a) + ft_abs(move.cost_b);
	return (move);
}
