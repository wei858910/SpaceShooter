class AEnemyBase : AActor
{
    UPROPERTY(DefaultComponent, RootComponent)
    USceneComponent Root;

    UPROPERTY(DefaultComponent)
    UStaticMeshComponent EnemyMesh;

    protected APawn TargetPawn;

    UFUNCTION(BlueprintOverride)
    void BeginPlay()
    {
        TArray<APawn> DefaultPawnArr;
        GetAllActorsOfClass(APawn, DefaultPawnArr);

        if (DefaultPawnArr.IsValidIndex(0))
        {
            TargetPawn = DefaultPawnArr[0];
        }
    }

    UFUNCTION(BlueprintOverride)
    void Tick(float DeltaSeconds)
    {
        LookAtTargetPawn();
    }

    void LookAtTargetPawn()
    {
        if (IsValid(TargetPawn))
        {
            FVector TargetLocation = TargetPawn.GetActorLocation();
            FVector SourceLocation = GetActorLocation();
            // FindLookAtRotation(const FVector& Start, const FVector& Target)
            FRotator TargetRotation = FRotator::MakeFromX(TargetLocation - SourceLocation);
            SetActorRotation(TargetRotation);
        }
    }
};