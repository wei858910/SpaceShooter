class AEnemyBase : AActor
{
    UPROPERTY(DefaultComponent, RootComponent)
    USceneComponent Root;

    UPROPERTY(DefaultComponent)
    UStaticMeshComponent EnemyMesh;

    protected APawn TargetPawn;

    UPROPERTY()
    float EnemyLookAtTargetInterpSpeed = 3.;

    UPROPERTY()
    TSubclassOf<ABlasterBeamBase> BlasterBeamClass;

    protected FName Socket_L = n"Socket_L";
    protected FName Socket_M = n"Socket_M";
    protected FName Socket_R = n"Socket_R";

    UFUNCTION(BlueprintOverride)
    void BeginPlay()
    {
        TArray<APawn> DefaultPawnArr;
        GetAllActorsOfClass(APawn, DefaultPawnArr);

        if (DefaultPawnArr.IsValidIndex(0))
        {
            TargetPawn = DefaultPawnArr[0];
        }

        SpawnBreamBlaster();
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
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(Socket_L), 5.f, LineColor = FLinearColor::DPink);
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(Socket_M), 5.f, LineColor = FLinearColor::Green);
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(Socket_R), 5.f, LineColor = FLinearColor::LucBlue);
    }

    void SpawnBreamBlaster()
    {
        if (IsValid(BlasterBeamClass))
        {
            FVector SocketLeftLocation = EnemyMesh.GetSocketLocation(Socket_L);
            FVector SocketMiddleLocation = EnemyMesh.GetSocketLocation(Socket_M);
            FVector SocketRightLocation = EnemyMesh.GetSocketLocation(Socket_R);

            FRotator BeamRotation = GetActorRotation();

            SpawnActor(BlasterBeamClass, SocketLeftLocation, BeamRotation).SetLifeSpan(5.f);
            SpawnActor(BlasterBeamClass, SocketMiddleLocation, BeamRotation).SetLifeSpan(4.f);
            SpawnActor(BlasterBeamClass, SocketRightLocation, BeamRotation).SetLifeSpan(3.f);
        }
    }
};