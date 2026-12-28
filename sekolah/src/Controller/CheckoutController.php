<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class CheckoutController extends AbstractController
{
	#[Route('/checkout')]
	public function checkout(): Response
	{
		$cart = ['items' => 3, 'total' => 41.5];
		// inspect it in the toolbar, no var_dump() + die() needed
		// dump($cart);
		return $this->render('checkout/index.html.twig', [
			'cart' => $cart,
		]);
	}
}
