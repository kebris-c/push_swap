/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   cache.c                                            :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: kebris-c <kebris-c@student.42madrid.c      +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/10/16 21:38:27 by kebris-c          #+#    #+#             */
/*   Updated: 2025/10/20 23:27:31 by kebris-c         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"

static void	init_cache_positions(t_pos_cache *cache, int size)
{
	int	i;

	i = 0;
	while (i < size)
	{
		cache->positions[i] = -1;
		i++;
	}
}

static int	get_max_index(t_stack *stack)
{
	t_node	*curr;
	int		max;

	max = 0;
	curr = stack->head;
	while (curr)
	{
		if (curr->ind > max)
			max = curr->ind;
		curr = curr->next;
	}
	return (max);
}

t_pos_cache	*build_cache(t_stack *stack)
{
	t_pos_cache	*cache;
	t_node		*curr;
	int			pos;

	if (!stack || stack->size <= 0)
		return (NULL);
	stack->max_ind = get_max_index(stack);
	cache = malloc(sizeof(*cache));
	if (!cache)
		return (NULL);
	cache->arr_size = stack->max_ind + 1;
	cache->positions = malloc(sizeof(*cache->positions) * cache->arr_size);
	if (!cache->positions)
		return (free(cache), NULL);
	init_cache_positions(cache, cache->arr_size);
	pos = 0;
	curr = stack->head;
	while (curr)
	{
		if (curr->ind >= 0 && curr->ind < cache->arr_size)
			cache->positions[curr->ind] = pos;
		pos++;
		curr = curr->next;
	}
	return (cache);
}

int	get_pos_from_cache(t_pos_cache *cache, int ind)
{
	if (!cache || ind < 0 || ind >= cache->arr_size)
		return (-1);
	return (cache->positions[ind]);
}

void	free_caches(t_caches *caches)
{
	if (caches->cache_a)
	{
		if (caches->cache_a->positions)
			free(caches->cache_a->positions);
		free(caches->cache_a);
	}
	if (caches->cache_b)
	{
		if (caches->cache_b->positions)
			free(caches->cache_b->positions);
		free(caches->cache_b);
	}
}
