<?php
// src/Dto/SignupRequest.php
namespace App\Dto;

use Symfony\Component\Validator\Constraints as Assert;

class SignupRequest
{
	#[Assert\NotBlank]
	#[Assert\Email]
	public ?string $email = null;

	#[Assert\NotBlank]
	#[Assert\Length(min: 8)]
	public ?string $plainPassword = null;
}
