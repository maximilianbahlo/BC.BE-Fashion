#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594467 "BET FD Create Order Type"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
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
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'PREORDER', 'Preorder Purchase', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'REORDER', 'Reorder', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'ROH', 'Raw material', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Purchase, 'SAMPLE', 'Sample', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SAMPLE', 'Sample order to Customers', false, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'SOFORT', 'Immediate order', true, false);
        Clear(BETFNOrderType);
        CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, 'VORORDER', 'Preorder Sales', false, true);

        // use order types in test data
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use Order Type (Variable) Sal." := true;
        BETFNFashionSetup."Sales Preorder Order Type" := 'VORORDER';
        BETFNFashionSetup."Sales Reorder Order Type" := 'SOFORT';
        BETFNFashionSetup."Purch. Preorder Order Type" := 'PREORDER';
        BETFNFashionSetup."Purch. Reorder Order Type" := 'REORDER';
        BETFNFashionSetup.Modify();
    end;
}