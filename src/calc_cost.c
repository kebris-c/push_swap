/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   calc_cost.c                                        :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: kebris-c <kebris-c@student.42madrid.c      +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/10/13 18:32:07 by kebris-c          #+#    #+#             */
/*   Updated: 2025/10/13 18:32:25 by kebris-c         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"

void	calc_cost(int pos, int size, t_move *move, int flag)
{
	if (flag == 'a')
	{
		if (pos <= size / 2)
			move->cost_a = pos;
		else
			move->cost_a = pos - size;
	}
	else if (flag == 'b')
	{
		if (pos <= size / 2)
			move->cost_b = pos;
		else
			move->cost_b = pos - size;
	}
}
