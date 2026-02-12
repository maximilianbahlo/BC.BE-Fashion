interface "BET FN Item Request Location"
{
    Access = Public;

    /// <summary>
    /// Gets the Location from where the item will be transferred.
    /// </summary>
    /// <param name="BETFNItemRequestLine">The item request line with an item variant and</param>
    /// <returns>The transfer-from location code</returns>
    procedure GetTransferFromCode(BETFNItemRequestLine: Record "BET FN Item Request Line") LocationCode: Code[10];
}