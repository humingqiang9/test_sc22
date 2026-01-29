// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler.h"
#include "GameFramework/PlayerInput.h"
#include "Engine/World.h"
#include "Kismet/GameplayStatics.h"

// Constructor
UPlayerInputHandler::UPlayerInputHandler()
{
	PrimaryComponentTick.bCanEverTick = true;
}

// Begin play - setup input bindings
void UPlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();

	// Get the player controller and setup input bindings
	APlayerController* PlayerController = UGameplayStatics::GetPlayerController(GetWorld(), 0);
	if (PlayerController)
	{
		APlayerInput* PlayerInput = PlayerController->GetPlayerInput();
		if (PlayerInput)
		{
			// Bind movement axes
			PlayerInput->BindAxis("MoveForward", this, &UPlayerInputHandler::OnMoveForward);
			PlayerInput->BindAxis("MoveRight", this, &UPlayerInputHandler::OnMoveRight);
			PlayerInput->BindAxis("LookUp", this, &UPlayerInputHandler::OnLookUp);
			PlayerInput->BindAxis("LookRight", this, &UPlayerInputHandler::OnLookRight);

			// Bind action buttons
			PlayerInput->BindAction("Jump", IE_Pressed, this, &UPlayerInputHandler::OnJumpPressed);
			PlayerInput->BindAction("Jump", IE_Released, this, &UPlayerInputHandler::OnJumpReleased);
			PlayerInput->BindAction("Run", IE_Pressed, this, &UPlayerInputHandler::OnRunPressed);
			PlayerInput->BindAction("Run", IE_Released, this, &UPlayerInputHandler::OnRunReleased);
			PlayerInput->BindAction("Interact", IE_Pressed, this, &UPlayerInputHandler::OnInteractPressed);
			PlayerInput->BindAction("Fire", IE_Pressed, this, &UPlayerInputHandler::OnFirePressed);
		}
	}
}

// Tick function - process input each frame if needed
void UPlayerInputHandler::TickComponent(float DeltaTime, ELevelTick TickType, FActorComponentTickFunction* ThisTickFunction)
{
	Super::TickComponent(DeltaTime, TickType, ThisTickFunction);

	// Update input state if needed
	UpdateInputState(DeltaTime);
}

// Movement input callbacks
void UPlayerInputHandler::OnMoveForward(float Value)
{
	MovementInput.X = FMath::Clamp(Value, -1.0f, 1.0f);
	OnMovementInputChanged();
}

void UPlayerInputHandler::OnMoveRight(float Value)
{
	MovementInput.Y = FMath::Clamp(Value, -1.0f, 1.0f);
	OnMovementInputChanged();
}

// Look input callbacks
void UPlayerInputHandler::OnLookUp(float Value)
{
	LookInput.X = FMath::Clamp(Value, -1.0f, 1.0f);
	OnLookInputChanged();
}

void UPlayerInputHandler::OnLookRight(float Value)
{
	LookInput.Y = FMath::Clamp(Value, -1.0f, 1.0f);
	OnLookInputChanged();
}

// Action callbacks
void UPlayerInputHandler::OnJumpPressed()
{
	bJumpPressed = true;
	OnActionTriggered(EPlayerAction::Jump);
}

void UPlayerInputHandler::OnJumpReleased()
{
	bJumpPressed = false;
	OnActionTriggered(EPlayerAction::JumpReleased);
}

void UPlayerInputHandler::OnRunPressed()
{
	bRunPressed = true;
	OnActionTriggered(EPlayerAction::Run);
}

void UPlayerInputHandler::OnRunReleased()
{
	bRunPressed = false;
	OnActionTriggered(EPlayerAction::RunReleased);
}

void UPlayerInputHandler::OnInteractPressed()
{
	bInteractPressed = true;
	OnActionTriggered(EPlayerAction::Interact);
}

void UPlayerInputHandler::OnFirePressed()
{
	bFirePressed = true;
	OnActionTriggered(EPlayerAction::Fire);
}

// Input state processing
void UPlayerInputHandler::UpdateInputState(float DeltaTime)
{
	// Smooth movement input if needed
	if (bUseSmoothMovement)
	{
		SmoothedMovementInput = FMath::Lerp(
			SmoothedMovementInput,
			FVector2D(MovementInput.X, MovementInput.Y),
			DeltaTime * MovementSmoothSpeed
		);
	}
	else
	{
		SmoothedMovementInput = FVector2D(MovementInput.X, MovementInput.Y);
	}

	// Smooth look input if needed
	if (bUseSmoothLook)
	{
		SmoothedLookInput = FMath::Lerp(
			SmoothedLookInput,
			FVector2D(LookInput.X, LookInput.Y),
			DeltaTime * LookSmoothSpeed
		);
	}
	else
	{
		SmoothedLookInput = FVector2D(LookInput.X, LookInput.Y);
	}
}

// Public getters
FVector2D UPlayerInputHandler::GetMovementInput() const
{
	return bUseSmoothMovement ? SmoothedMovementInput : FVector2D(MovementInput.X, MovementInput.Y);
}

FVector2D UPlayerInputHandler::GetLookInput() const
{
	return bUseSmoothLook ? SmoothedLookInput : FVector2D(LookInput.X, LookInput.Y);
}

bool UPlayerInputHandler::IsMoving() const
{
	return GetMovementInput().Size() > KINDA_SMALL_NUMBER;
}

bool UPlayerInputHandler::IsLooking() const
{
	return GetLookInput().Size() > KINDA_SMALL_NUMBER;
}

// Custom event dispatchers
void UPlayerInputHandler::OnMovementInputChanged()
{
	// Trigger custom event for movement changes
	if (OnMoveDelegate.IsBound())
	{
		OnMoveDelegate.Execute(GetMovementInput());
	}
}

void UPlayerInputHandler::OnLookInputChanged()
{
	// Trigger custom event for look changes
	if (OnLookDelegate.IsBound())
	{
		OnLookDelegate.Execute(GetLookInput());
	}
}

void UPlayerInputHandler::OnActionTriggered(EPlayerAction Action)
{
	// Trigger custom event for action triggers
	if (OnActionDelegate.IsBound())
	{
		OnActionDelegate.Execute(Action);
	}
}

// Helper function to check if any action is pressed
bool UPlayerInputHandler::IsAnyActionPressed() const
{
	return bJumpPressed || bRunPressed || bInteractPressed || bFirePressed;
}

// Helper function to reset input state
void UPlayerInputHandler::ResetInputState()
{
	MovementInput = FVector2D::ZeroVector;
	LookInput = FVector2D::ZeroVector;
	bJumpPressed = false;
	bRunPressed = false;
	bInteractPressed = false;
	bFirePressed = false;
	SmoothedMovementInput = FVector2D::ZeroVector;
	SmoothedLookInput = FVector2D::ZeroVector;
}
