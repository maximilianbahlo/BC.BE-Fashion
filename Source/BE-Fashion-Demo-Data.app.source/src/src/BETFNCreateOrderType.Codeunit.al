codeunit 50525 "BET FN Create Order Type"
{
    trigger OnRun()
    begin
        CreateOrderTypes();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo order types
    /// </summary>
    /// <param name="BETFNOrderType"></param>
    /// <param name="OrderTypeType"></param>
    /// <param name="OrdTypeCode"></param>
    /// <param name="Description"></param>
    /// <param name="CheckAvail"></param>
    /// <param name="CheckSeasCol"></param>
    local procedure CreateOrderType(var BETFNOrderType: Record "BET FN Order Type"; OrderTypeType: Option Purchase,Sale; OrdTypeCode: Code[10]; Description: Text[30]; CheckAvail: Boolean; CheckSeasCol: Boolean)
    begin
        BETFNOrderType.Init();
        BETFNOrderType.Code := OrdTypeCode;
        BETFNOrderType.Description := Description;
        BETFNOrderType.Type := OrderTypeType;
        BETFNOrderType."Check Availability" := CheckAvail;
        BETFNOrderType."Check Season Colours" := CheckSeasCol;
        BETFNOrderType.Insert();
    end;

    /// <summary>
    /// Creates fashion order types
    /// </summary>
    local procedure CreateOrderTypes()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNOrderType: Record "BET FN Order Type";
    begin
        // Create FN Order Types
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Vororder', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'REORDER', 'Nachorder', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'ROH', 'Rohmaterial', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'SAMPLE', 'Mustereinkauf', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SAMPLE', 'Musterlieferung an Kunden', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SOFORT', 'Sofortauftrag', true, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'VORORDER', 'Vororder', false, true);

        // use order types in test data
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Sal." := true;
        BETFNFashionSetup."Sales Preorder Order Type" := 'VORORDER';
        BETFNFashionSetup."Sales Reorder Order Type" := 'SOFORT';
        BETFNFashionSetup."Use Order Type (Variable) Pur." := true;
        BETFNFashionSetup."Purch. Preorder Order Type" := 'PREORDER';
        BETFNFashionSetup."Purch. Reorder Order Type" := 'REORDER';
        BETFNFashionSetup.Modify();
    end;
}