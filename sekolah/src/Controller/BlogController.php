<?php
namespace App\Controller;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class BlogController
{
    #[Route('/blog', name: 'blog_list')]
    public function list(): Response
    {
		return new Response('', Response::HTTP_OK);    
	}

    #[Route('/blog/{slug}', name: 'blog_show')]
    public function show(string $slug): Response
    {
		return new Response('', Response::HTTP_OK);    
	}

    #[Route('/blog/archive/{year}', requirements: ['year' => '\d{4}'])]
    public function archive(int $year): Response
    {
		return new Response('', Response::HTTP_OK);    
	}
	
}