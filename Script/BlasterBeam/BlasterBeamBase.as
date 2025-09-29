class ABlasterBeamBase : AActor
{
    UPROPERTY(DefaultComponent, RootComponent)
    USceneComponent Root;

    UPROPERTY(DefaultComponent)
    UStaticMeshComponent BlasterBeamMesh;

    UPROPERTY(DefaultComponent)
    UProjectileMovementComponent ProjectileMovement;
    default ProjectileMovement.InitialSpeed = 1000.f;
    default ProjectileMovement.MaxSpeed = 0.f;
    default ProjectileMovement.ProjectileGravityScale = 0.f;

    default InitialLifeSpan = 10.f;

    UFUNCTION(BlueprintOverride)
    void BeginPlay()
    {
    }

    // UFUNCTION(BlueprintOverride)
    // void Tick(float DeltaSeconds)
    // {
    //     FVector ForwardVector = GetActorForwardVector();
    //     ForwardVector.Normalize();
    //     ForwardVector *= 4000.f * DeltaSeconds;

    //     AddActorWorldOffset(ForwardVector);
    // }
};