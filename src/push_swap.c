/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   push_swap.c                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: kebris-c <kebris-c@student.42madrid.c      +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/10/05 12:49:20 by kebris-c          #+#    #+#             */
/*   Updated: 2025/10/20 23:26:34 by kebris-c         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"

static t_move	stackmap(t_stack *a, t_stack *b, t_caches caches, \
		t_move (*cost_fn)(t_node *, t_stack *, t_stack *, t_caches))
{
	t_stackmap_aux	var;

	var.best = NULL;
	var.curr = b->head;
	var.best_m.node = NULL;
	var.best_cost = INT_MAX;
	while (var.curr)
	{
		var.m = cost_fn(var.curr, a, b, caches);
		if (!var.best || var.m.total_cost < var.best_cost || (var.m.total_cost \
			== var.best_cost && (ft_max(ft_abs(var.m.cost_a), \
			ft_abs(var.m.cost_b)) < ft_max(ft_abs(var.best_m.cost_a), \
			ft_abs(var.best_m.cost_b)))) || (var.m.total_cost == var.best_cost \
			&& ft_max(ft_abs(var.m.cost_a), ft_abs(var.m.cost_b)) == \
			ft_max(ft_abs(var.best_m.cost_a), ft_abs(var.best_m.cost_b)) \
			&& ft_abs(var.m.cost_a) < ft_abs(var.best_m.cost_a)))
		{
			var.best = var.curr;
			var.best_cost = var.m.total_cost;
			var.best_m = var.m;
		}
		var.curr = var.curr->next;
	}
	return (var.best_m);
}

static void	perform_rotations(t_stack *a, t_stack *b, t_move m)
{
	while (m.cost_a > 0 && m.cost_b > 0 && m.abs_cost_a > 0 && m.abs_cost_b > 0)
	{
		m.abs_cost_a--;
		m.abs_cost_b--;
		print_rule_ab(rr, a, b, "rr");
	}
	while (m.cost_a < 0 && m.cost_b < 0 && m.abs_cost_a > 0 && m.abs_cost_b > 0)
	{
		m.abs_cost_a--;
		m.abs_cost_b--;
		print_rule_ab(rrr, a, b, "rrr");
	}
	if (m.cost_a > 0)
		while (m.abs_cost_a-- > 0)
			print_rule_s(ra, a, "ra");
	else if (m.cost_a < 0)
		while (m.abs_cost_a-- > 0)
			print_rule_s(rra, a, "rra");
	if (m.cost_b > 0)
		while (m.abs_cost_b-- > 0)
			print_rule_s(rb, b, "rb");
	else if (m.cost_b < 0)
		while (m.abs_cost_b-- > 0)
			print_rule_s(rrb, b, "rrb");
}

static int	return_to_a(t_stack *a, t_stack *b)
{
	t_caches	caches;
	t_move		best_move;
	int			i;

	caches.cache_a = build_cache(a);
	caches.cache_b = build_cache(b);
	i = 0;
	while (b->size > 0)
	{
		best_move = stackmap(a, b, caches, find_pos_calc_cost);
		best_move.abs_cost_a = ft_abs(best_move.cost_a);
		best_move.abs_cost_b = ft_abs(best_move.cost_b);
		perform_rotations(a, b, best_move);
		print_rule_ab(pa, a, b, "pa");
		free_caches(&caches);
		caches.cache_a = build_cache(a);
		caches.cache_b = build_cache(b);
	}
	return (free_caches(&caches), EXIT_SUCCESS);
}

static int	rotate_a_to_min(t_stack *a)
{
	t_node	*curr;
	int		min_ind_pos;

	if (!a || !a->head || is_sorted(a))
		return (EXIT_FAILURE);
	min_ind_pos = 0;
	curr = a->head;
	while (curr)
	{
		if (curr->ind == 0)
			break ;
		min_ind_pos++;
		curr = curr->next;
	}
	if (!curr)
		return (EXIT_FAILURE);
	if (min_ind_pos <= a->size / 2)
		while (min_ind_pos--)
			print_rule_s(ra, a, "ra");
	else
		while (min_ind_pos++ < a->size)
			print_rule_s(rra, a, "rra");
	return (EXIT_SUCCESS);
}

int	push_swap(t_stack *a, t_stack *b, int size)
{
	if (normalize_index(a, size) == EXIT_FAILURE)
		return (EXIT_FAILURE);
	if (find_push_lis(a, b, size) == EXIT_FAILURE)
		return (EXIT_FAILURE);
	if (return_to_a(a, b) == EXIT_FAILURE)
		return (EXIT_FAILURE);
	if (rotate_a_to_min(a) == EXIT_FAILURE)
		return (EXIT_FAILURE);
	return (EXIT_SUCCESS);
}
