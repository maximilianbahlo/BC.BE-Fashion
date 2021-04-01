/// <summary>
/// [create-item-prices]
/// Modules: 
/// </summary>
page 5232573 "BET FN Create Item Prices"
{
    // Create Purchase and Sales Prices from item card

    // beterna MTH 27.11.17 aus camano

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Create Item Prices';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    SourceTable = Item;
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
    ObsoleteTag = '16.0';

    layout
    {
        area(content)
        {
            group(ItemFrame)
            {
                Caption = 'Item';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the No.';
                }
                group(Colour)
                {
                    Caption = 'Colour';
                    field("Colour Code"; ColourCode_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Code';
                        ToolTip = 'Specifies the Colour Code.';
                        TableRelation = "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."));

                        trigger OnValidate()
                        var
                            ColoursAssigned_LT: Record "BET FN Colours Assigned";
                        begin
                            ColourDescription_G := '';

                            if ColourCode_G <> '' then begin
                                ColoursAssigned_LT.Get(Rec."No.", ColourCode_G);
                                ColourDescription_G := ColoursAssigned_LT."Colour Description";
                            end;
                        end;
                    }
                    field("Colour Description"; ColourDescription_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Description';
                        ToolTip = 'Specifies the Colour Description.';
                        Editable = false;
                    }
                }
                group(Size)
                {
                    Caption = 'Size';
                    field("Size Run"; SizeRunsAssigned_GT."Size Run")
                    {
                        ApplicationArea = All;
                        Caption = 'Size Run';
                        ToolTip = 'Specifies the Size Run.';
                        TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."));

                        trigger OnValidate()
                        begin
                            Rec.SetFilter("BET FN Size Run Filter", '=%1', SizeRunsAssigned_GT."Size Run");
                            SizesAssigned_GT.Size := '';
                        end;
                    }
                    field("<Control73304>"; SizesAssigned_GT.Size)
                    {
                        ApplicationArea = All;
                        Caption = 'Size';
                        ToolTip = 'Specifies the Size.';
                        TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run Filter"));
                    }
                }
                group("New Prices")
                {
                    Caption = 'New Prices';
                    field("Starting Date"; StartingDate_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Starting Date';
                        ToolTip = 'Specifies the Starting Date.';
                    }
                }
                group("Purchase Price")
                {
                    Caption = 'Purchase Price';
                    field("Vendor No."; Vendor_GT."No.")
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor';
                        TableRelation = Vendor;
                        ToolTip = 'Specifies the Vendor.';

                        trigger OnValidate()
                        begin
                            Vendor_GT.Get(Vendor_GT."No.");

                            PurchasePrice_GT."Vendor No." := Vendor_GT."No.";
                            PurchasePrice_GT."Currency Code" := Vendor_GT."Currency Code";

                            CurrPage.Update();
                        end;
                    }
                    field("Currency Code"; Vendor_GT."Currency Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Currency Code';
                        Editable = false;
                        ToolTip = 'Specifies the Currency Code.';
                    }
                    field("Direct Unit Cost"; PurchasePrice_GT."Direct Unit Cost")
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Price';
                        ToolTip = 'Specifies the Purchase Price.';

                        trigger OnValidate()
                        var
                            ColoursAssigned_LT: Record "BET FN Colours Assigned";
                        begin
                            ColourDescription_G := '';

                            if ColourCode_G <> '' then begin
                                ColoursAssigned_LT.Get(Rec."No.", ColourCode_G);
                                ColourDescription_G := ColoursAssigned_LT."Colour Description";
                            end;
                        end;
                    }
                }
                group("Sales Price")
                {
                    Caption = 'Sales Price';
                    field("Sales Type"; SalesPrice_GT."Sales Type")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Type';
                        ToolTip = 'Specifies the Sales Type.';

                        trigger OnValidate()
                        begin
                            SalesCodeEditable_G := not (SalesPrice_GT."Sales Type" in [SalesPrice_GT."Sales Type"::"All Customers", SalesPrice_GT."Sales Type"::Campaign]);
                            SalesPriceFieldsEditable_G := SalesPrice_GT."Sales Type" = SalesPrice_GT."Sales Type"::"All Customers";
                            SalesPrice_GT."Sales Code" := '';
                            SalesPrice_GT."Currency Code" := '';
                            SalesPrice_GT."Price Includes VAT" := false;
                        end;
                    }
                    field("Sales Code"; SalesPrice_GT."Sales Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Code';
                        Editable = SalesCodeEditable_G;
                        ToolTip = 'Specifies the Sales Code.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            Customer_LT: Record Customer;
                            CustomerPriceGroup_LT: Record "Customer Price Group";
                            CustomerList_LP: Page "Customer List";
                            CustomerPriceGroups_LP: Page "Customer Price Groups";
                        begin
                            case SalesPrice_GT."Sales Type" of
                                SalesPrice_GT."Sales Type"::"Customer Price Group":
                                    begin
                                        Clear(CustomerPriceGroup_LT);
                                        Clear(CustomerPriceGroups_LP);
                                        CustomerPriceGroups_LP.LookupMode := true;
                                        if CustomerPriceGroups_LP.RunModal() = Action::LookupOK then begin
                                            CustomerPriceGroups_LP.GetRecord(CustomerPriceGroup_LT);
                                            SalesPrice_GT."Sales Code" := CustomerPriceGroup_LT.Code;
                                            SalesPrice_GT."Currency Code" := CustomerPriceGroup_LT."BET FN Currency Code";
                                            SalesPrice_GT."Price Includes VAT" := CustomerPriceGroup_LT."Price Includes VAT";
                                        end;
                                    end;
                                SalesPrice_GT."Sales Type"::Customer:
                                    begin
                                        Clear(Customer_LT);
                                        Clear(CustomerList_LP);
                                        CustomerList_LP.LookupMode := true;
                                        if CustomerList_LP.RunModal() = Action::LookupOK then begin
                                            CustomerList_LP.GetRecord(Customer_LT);
                                            SalesPrice_GT."Sales Code" := Customer_LT."No.";
                                            SalesPrice_GT."Currency Code" := Customer_LT."Currency Code";
                                            SalesPrice_GT."Price Includes VAT" := Customer_LT."Prices Including VAT";
                                        end;
                                    end;
                            end;
                        end;

                        trigger OnValidate()
                        var
                            Customer_LT: Record Customer;
                            CustomerPriceGroup_LT: Record "Customer Price Group";
                        begin
                            if SalesPrice_GT."Sales Code" <> '' then begin
                                case SalesPrice_GT."Sales Type" of
                                    SalesPrice_GT."Sales Type"::"Customer Price Group":
                                        begin
                                            CustomerPriceGroup_LT.Get(SalesPrice_GT."Sales Code");
                                            SalesPrice_GT."Currency Code" := CustomerPriceGroup_LT."BET FN Currency Code";
                                            SalesPrice_GT."Price Includes VAT" := CustomerPriceGroup_LT."Price Includes VAT";
                                        end;
                                    SalesPrice_GT."Sales Type"::Customer:
                                        begin
                                            Customer_LT.Get(SalesPrice_GT."Sales Code");
                                            SalesPrice_GT."Currency Code" := Customer_LT."Currency Code";
                                            SalesPrice_GT."Price Includes VAT" := Customer_LT."Prices Including VAT";
                                        end;
                                end;
                            end;
                        end;
                    }
                    field("Currency Code Col."; SalesPrice_GT."Currency Code")
                    {
                        ApplicationArea = All;
                        Caption = 'Currency Code';
                        Editable = SalesPriceFieldsEditable_G;
                        TableRelation = Currency;
                        ToolTip = 'Specifies the Currency Code.';

                        trigger OnValidate()
                        var
                            Currency_LT: Record Currency;
                        begin
                            if SalesPrice_GT."Currency Code" <> '' then
                                Currency_LT.Get(SalesPrice_GT."Currency Code");
                        end;
                    }
                    field("Price Includes VAT"; SalesPrice_GT."Price Includes VAT")
                    {
                        ApplicationArea = All;
                        Caption = 'Prices incl. VAT';
                        ToolTip = 'Specifies the Prices incl. VAT.';
                        Editable = SalesPriceFieldsEditable_G;
                    }
                    field("Unit Price"; SalesPrice_GT."Unit Price")
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Price';
                        ToolTip = 'Specifies the Sales Price.';
                    }
                }
            }
            part(Control73301; "BET FN Purchase Prs ListPart")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
                SubPageView = SORTING("Item No.", "Vendor No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
                              ORDER(Ascending);
            }
            part(Control73300; "BET FN Sales Prices ListPart")
            {
                ApplicationArea = All;
                SubPageLink = "Item No." = FIELD("No.");
                SubPageView = SORTING("Item No.", "Sales Type", "Sales Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
                              ORDER(Ascending);
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CreatePrices)
            {
                ApplicationArea = All;
                Caption = 'Create Prices';
                Image = PriceAdjustment;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Create Prices.';

                trigger OnAction()
                var
                    ItemVariant_LT: Record "Item Variant";
                    CreateItemPricesMgt_LC: Codeunit "BET FN Create Item Prices Mgt";
                begin
                    if SizesAssigned_GT.Size <> '' then
                        SizeRunsAssigned_GT.TestField("Size Run");

                    if SalesPrice_GT."Unit Price" <> 0 then begin
                        if SalesPrice_GT."Sales Type" = SalesPrice_GT."Sales Type"::"All Customers" then
                            SalesPrice_GT.TestField("Sales Code", '')
                        else
                            SalesPrice_GT.TestField("Sales Code");
                    end;

                    Clear(ItemVariant_LT);
                    ItemVariant_LT."Item No." := Rec."No.";
                    ItemVariant_LT."BET FN Colour" := ColourCode_G;
                    ItemVariant_LT."BET FN Size Run" := SizeRunsAssigned_GT."Size Run";
                    ItemVariant_LT."BET FN Size" := SizesAssigned_GT.Size;

                    CreateItemPricesMgt_LC.SetNewItemPrices(ItemVariant_LT, StartingDate_G, SalesPrice_GT, PurchasePrice_GT);
                end;
            }
        }
    }

    trigger OnClosePage()
    begin
        Rec.SetRange("BET FN Size Run Filter");
    end;

    trigger OnOpenPage()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        CustomerPriceGroup_GT: Record "Customer Price Group";
    begin
        Item_LT.Get(Rec."No.");
        Item_LT.TestField("Vendor No.");
        Vendor_GT.Get(Item_LT."Vendor No.");

        Clear(SizesAssigned_GT);
        Clear(SizeRunsAssigned_GT);

        Clear(PurchasePrice_GT);
        PurchasePrice_GT."Item No." := Item_LT."No.";
        PurchasePrice_GT."Vendor No." := Vendor_GT."No.";
        PurchasePrice_GT."Currency Code" := Vendor_GT."Currency Code";

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", Rec."No.");
        if SizeRunsAssigned_LT.FindFirst() and (SizeRunsAssigned_LT.Next() = 0) then begin
            SizeRunsAssigned_GT."Size Run" := SizeRunsAssigned_LT."Size Run";
            SizesAssigned_GT.SetRange("Size Run", SizeRunsAssigned_GT."Size Run");
        end;

        Rec.SetFilter("BET FN Size Run Filter", '=%1', SizeRunsAssigned_GT."Size Run");

        Clear(SalesPrice_GT);
        SalesPrice_GT."Item No." := Rec."No.";
        SalesPrice_GT."Sales Type" := SalesPrice_GT."Sales Type"::"Customer Price Group";
        SalesCodeEditable_G := true;
        FashionSetup_LT.Get();
        if FashionSetup_LT."Retail Price Group" <> '' then
            SalesPrice_GT."Sales Code" := FashionSetup_LT."Retail Price Group";

        if CustomerPriceGroup_GT.Get(SalesPrice_GT."Sales Code") then begin
            SalesPrice_GT."Price Includes VAT" := CustomerPriceGroup_GT."Price Includes VAT";
            SalesPrice_GT."Currency Code" := CustomerPriceGroup_GT."BET FN Currency Code";
        end;
    end;

    var
        SizeRunsAssigned_GT: Record "BET FN Size Runs Assigned";
        SizesAssigned_GT: Record "BET FN Sizes Assigned";
        SalesPrice_GT: Record "Sales Price";
        PurchasePrice_GT: Record "Purchase Price";
        Vendor_GT: Record Vendor;
        ColourCode_G: Code[10];
        ColourDescription_G: Text;
        StartingDate_G: Date;
        SalesCodeEditable_G: Boolean;
        SalesPriceFieldsEditable_G: Boolean;
}

