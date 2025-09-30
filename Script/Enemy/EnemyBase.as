class AEnemyBase : AActor
{
    UPROPERTY(DefaultComponent, RootComponent)
    USceneComponent Root;

    UPROPERTY(DefaultComponent)
    USceneComponent MeshRoot;

    UPROPERTY(DefaultComponent, Attach = MeshRoot)
    UStaticMeshComponent EnemyMesh;

    protected APawn TargetPawn;

    UPROPERTY()
    float EnemyLookAtTargetInterpSpeed = 3.;

    UPROPERTY()
    TSubclassOf<ABlasterBeamBase> BlasterBeamClass;

    UPROPERTY()
    UNiagaraSystem BlasterBeamBurst;

    UPROPERTY()
    UMetaSoundSource RifleFireSound;

    UPROPERTY(Category = "Rfile")
    protected FName Socket_L = n"Socket_L";
    UPROPERTY(Category = "Rfile")
    protected FName Socket_M = n"Socket_M";
    UPROPERTY(Category = "Rfile")
    protected FName Socket_R = n"Socket_R";

    UFUNCTION(BlueprintOverride)
    void BeginPlay()
    {
        System::SetTimer(this, n"GetDefaultPawn", 2.f, false);
        System::SetTimer(this, n"SpawnBeamBlaster", 3.f, true);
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

        // DrawDebugSphereAtSocketLocation();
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
    void SpawnBeamBlaster()
    {
        if (IsValid(BlasterBeamClass))
        {
            SpawnBeam(Socket_L);
            SpawnBeam(Socket_M);
            SpawnBeam(Socket_R);

            SpawnBeamBurst(Socket_L);
            SpawnBeamBurst(Socket_M);
            SpawnBeamBurst(Socket_R);
        }
    }

    void SpawnBeam(const FName SocketName)
    {
        if (BlasterBeamClass == nullptr)
            return;

        FVector SocketLocation = EnemyMesh.GetSocketLocation(SocketName);
        FRotator SocketRotation = GetActorRotation();

        SpawnActor(BlasterBeamClass, SocketLocation, SocketRotation);
    }

    void SpawnBeamBurst(const FName SocketName)
    {
        if (BlasterBeamBurst == nullptr)
            return;

        FTransform SocketTransform = EnemyMesh.GetSocketTransform(SocketName);
        Niagara::SpawnSystemAtLocation(BlasterBeamBurst, SocketTransform.GetLocation(), SocketTransform.GetRotation().Rotator());

        if (RifleFireSound == nullptr)
            return;
        Gameplay::PlaySoundAtLocation(RifleFireSound, SocketTransform.GetLocation(), SocketTransform.GetRotation().Rotator());
    }
};