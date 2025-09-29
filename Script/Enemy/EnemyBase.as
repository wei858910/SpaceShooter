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
        System::SetTimer(this, n"GetDefaultPawn", 2.f, false);
        System::SetTimer(this, n"SpawnBreamBlaster", 3.f, true);
    }

    UFUNCTION()
    void GetDefaultPawn()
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
            FRotator TargetRotation = GetTargetRotation();
            FRotator CurrentRotation = GetActorRotation();
            FRotator InterpRotation = Math::RInterpTo(CurrentRotation, TargetRotation, DeltaSeconds, EnemyLookAtTargetInterpSpeed);
            SetActorRotation(InterpRotation);
        }
    }

    protected FRotator GetTargetRotation()
    {
        FVector TargetLocation = TargetPawn.GetActorLocation();
        FVector SourceLocation = GetActorLocation();
        // FindLookAtRotation(const FVector& Start, const FVector& Target)
        FRotator TargetRotation = FRotator::MakeFromX(TargetLocation - SourceLocation);
        return TargetRotation;
    }

    void DrawDebugSphereAtSocketLocation()
    {
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(Socket_L), 5.f, LineColor = FLinearColor::DPink);
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(Socket_M), 5.f, LineColor = FLinearColor::Green);
        System::DrawDebugSphere(EnemyMesh.GetSocketLocation(Socket_R), 5.f, LineColor = FLinearColor::LucBlue);
    }

    UFUNCTION()
    void SpawnBreamBlaster()
    {
        if (IsValid(BlasterBeamClass))
        {
            FVector SocketLeftLocation = EnemyMesh.GetSocketLocation(Socket_L);
            FVector SocketMiddleLocation = EnemyMesh.GetSocketLocation(Socket_M);
            FVector SocketRightLocation = EnemyMesh.GetSocketLocation(Socket_R);

            FRotator BeamRotation = GetActorRotation();

            SpawnActor(BlasterBeamClass, SocketLeftLocation, BeamRotation);
            SpawnActor(BlasterBeamClass, SocketMiddleLocation, BeamRotation);
            SpawnActor(BlasterBeamClass, SocketRightLocation, BeamRotation);
        }
    }
};