codeunit 5079394 "BET FN Prod Helpers"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r;

    /// <summary>
    /// Gets the value for the visibility of fashion fields in manufacturing module
    /// </summary>
    /// <returns>Visibility value</returns>
    procedure SetUseFNProductionHandling(): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        exit(BETFNFashionSetup."Use FN Production Handling");
    end;
}