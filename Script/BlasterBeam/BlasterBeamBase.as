class ABlasterBeamBase : AActor
{
    UPROPERTY(DefaultComponent, RootComponent)
    USceneComponent Root;

    UPROPERTY(DefaultComponent)
    UStaticMeshComponent BlasterBeamMesh;

    UFUNCTION(BlueprintOverride)
    void BeginPlay()
    {
    }
};