class AEnemyBase : AActor
{
    UPROPERTY(DefaultComponent, RootComponent)
    USceneComponent Root;

    UPROPERTY(DefaultComponent)
    UStaticMeshComponent EnemyMesh;

    protected APawn TargetPawn;

    UPROPERTY()
    float EnemyLookAtTargetInterpSpeed = 3.;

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
        LookAtTargetPawn(DeltaSeconds);

        DrawDebugSphereAtSocketLocation();
    }

    void LookAtTargetPawn(float DeltaSeconds)
    {
        if (IsValid(TargetPawn))
        {
            FVector TargetLocation = TargetPawn.GetActorLocation();
            FVector SourceLocation = GetActorLocation();
            // FindLookAtRotation(const FVector& Start, const FVector& Target)
            FRotator TargetRotation = FRotator::MakeFromX(TargetLocation - SourceLocation);

            FRotator CurrentRotation = GetActorRotation();
            FRotator InterpRotation = Math::RInterpTo(CurrentRotation, TargetRotation, DeltaSeconds, EnemyLookAtTargetInterpSpeed);
            SetActorRotation(InterpRotation);
        }
    }

    void DrawDebugSphereAtSocketLocation()
    {
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(n"Socket_L"), 5.f, LineColor = FLinearColor::DPink);
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(n"Socket_M"), 5.f, LineColor = FLinearColor::Green);
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(n"Socket_R"), 5.f, LineColor = FLinearColor::LucBlue);
    }
};