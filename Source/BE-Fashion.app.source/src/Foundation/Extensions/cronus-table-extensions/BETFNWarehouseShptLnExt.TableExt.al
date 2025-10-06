/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5079439 "BET FN Warehouse Shpt Ln Ext" extends "Warehouse Shipment Line"
{
    // Fashion Keys:   Item No.,Location Code,Size Run,Size,Colour,Header Status,Shipment Date
    //                 Header Status
    //                 Source No.,Source Line No.,Source Subtype,Source Type
    //                 Item No.,Variant Code,Location Code  => Zuteilung
    //                 Allocation Document No.  => Zuteilung
    //                 Item No.,Location Code,Variant Code,Header Status,Shipment Date
    //                 Destination No.,Destination Type,Source Type,Source Subtype,Header Status  => CalcDeliveryStatus
    // 
    // Fashion MDE,Scan,WHS
    // 
    //                             - FillWhseShpmtLineFields_FN
    //                             - UpdateAmountsToShip_FN
    //                             - DeletePackageLines_FN
    //                        - Funktion "GetVariant_FN" wegen Nichtverwendung im Code gelöscht
    //                          Variant Code - OnValidate() in COD5232641 ausgelagert

    fields
    {
        field(5079200; "BET FN Allocation Document No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Allocation Document No.';
        }
        field(5079202; "BET FN Sales Order Outstd Qty"; Decimal)
        {

            CalcFormula = sum("Sales Line"."Outstanding Quantity" where("Document Type" = const(Order),
                                                                         "Document No." = field("Source No."),
                                                                         "Line No." = field("Source Line No.")));
            Caption = 'Sales Order Outst. Qty.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the outstanding quantity of the sales order.';
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
            begin
                WhseShptLineFunctions_LC.UpdateAmountsToShip_FN(Rec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                SizesAss_LT: Record "BET FN Sizes Assigned";
                WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
            begin
                WhseShptLineFunctions_LC.UpdateAmountsToShip_FN(Rec);

                if "BET FN Size" <> '' then begin
                    SizesAss_LT.Reset();
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    SizesAss_LT.Get("BET FN Size Run", "BET FN Size");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                    "BET FN Size Sequence" := SizesAss_LT.Sequence;
                end else
                    "BET FN Size Sequence" := 0;
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                ColAss_LT: Record "BET FN Colours Assigned";
                WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
            begin
                WhseShptLineFunctions_LC.UpdateAmountsToShip_FN(Rec);

                if "BET FN Colour" <> '' then begin
                    ColAss_LT.Reset();
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    ColAss_LT.Get("Item No.", "BET FN Colour");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                    "BET FN Colour Description" := ColAss_LT."Colour Description";
                end else
                    "BET FN Colour Description" := '';
            end;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."),
                                            "Colour Code" = field("BET FN Colour"),
                                            "Size Run" = field("BET FN Size Run"),
                                            Size = field("BET FN Size"));
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079221; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN', Locked = true;
            TableRelation = "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"),
                                            "Item No." = field("Item No."),
                                            "BET FN Colour" = field("BET FN Colour"),
                                            "BET FN Size Run" = field("BET FN Size Run"),
                                            "BET FN Size" = field("BET FN Size"));
            ToolTip = 'Specifies the GTIN Code.';
        }
        field(5079224; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5079226; "BET FN Header Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Header Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(5079227; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Editable = false;
            ToolTip = 'Specifies the Colour Description.';
        }
        field(5079228; "BET FN Size Sequence"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Size Sequence';
            Editable = false;
            ToolTip = 'Specifies the Size Sequence.';
        }
        field(5079229; "BET FN Comment"; Boolean)
        {

            CalcFormula = exist("Sales Comment Line" where("Document Type" = const(Order),
                                                            "No." = field("Source No."),
                                                            "Document Line No." = field("Source Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079230; "BET FN Unit Price"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 2;
            BlankZero = true;
            Caption = 'Unit Price';
            Editable = false;
            ToolTip = 'Specifies the Unit Price.';
        }
        field(5079231; "BET FN Line Discount Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            Editable = false;
            MaxValue = 100;
            MinValue = 0;
            ToolTip = 'Specifies the Line Discount %.';
        }
        field(5079232; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount';
            Editable = false;
            ToolTip = 'Specifies the Amount.';
        }
        field(5079233; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY)';
            Editable = false;
            ToolTip = 'Specifies the Amount (LCY).';
        }
        field(5079234; "BET FN Currency Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
        }
        field(5079235; "BET FN Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
        }
        field(5079236; "BET FN Amount Quantity To Ship"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount Qty. to Ship';
            Editable = false;
            ToolTip = 'Specifies the Amount of the quantity that will be shipped.';
        }
        field(5079237; "BET FN Amount LCY Qty To Shp"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Amount (LCY) Qty. to Ship';
            Editable = false;
            ToolTip = 'Specifies the Amount (LCY) of the quantity that will be shipped.';
        }
        field(5079238; "BET FN Quantity In Package"; Decimal)
        {

            CalcFormula = sum("BET FN Package Line".Quantity where("Shipment No." = field("No."),
                                                             "Shipment Line No." = field("Line No.")));
            Caption = 'Quantity in Package';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the quantity that is already in a package.';
        }
        field(5079239; "BET FN Line Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "BET FN Currency Code";
            AutoFormatType = 1;
            Caption = 'Line Discount Amount';
            ToolTip = 'Specifies the Line Discount Amount.';
        }
        field(5079240; "BET FN Line Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "BET FN Currency Code";
            AutoFormatType = 1;
            Caption = 'Line Amount';
            ToolTip = 'Specifies the Line Amount.';
        }
        field(5079241; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "BET FN Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            ToolTip = 'Specifies the Gross Sales Price (LCY).';
        }
        field(5079242; "BET FN Invoice Discount Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "BET FN Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount';
            Editable = false;
            ToolTip = 'Specifies the Inv. Discount Amount.';
        }
        field(5079243; "BET FN VAT Clause Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Clause Code';
            TableRelation = "VAT Clause";
            ToolTip = 'Specifies the VAT Clause Code.';
        }
        field(5079244; "BET FN Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
            ToolTip = 'Specifies the Suggested Retail Price.';
        }
        field(5079245; "BET FN Curr Code Sugd Ret Pr"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code Suggested Retail Price';
            ToolTip = 'Specifies the Currency Code of the Suggested Retail Price.';
        }
        field(5079246; "BET FN Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            Editable = false;
            TableRelation = "Customer Price Group";
            ToolTip = 'Specifies the Customer Price Group.';
        }
        field(5232650; "BET FN Zone For Picking"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone for Picking';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Zone for Picking.';
        }
        field(5232651; "BET FN Assigned User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned User ID';
            TableRelation = "Warehouse Employee" where("Location Code" = field("Location Code"));
        }
        field(5407507; "BET FN Item No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
            trigger OnLookup()
            var
                Item_LT: Record Item;
            begin
                Item_LT.Reset();
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                Item_LT.Get("Item No.");
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                if Page.RunModal(0, Item_LT) = Action::LookupOK then;
            end;
        }
        field(5407508; "BET FN Quantity For Manual Pkg"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Quantity for manual Package';
            DecimalPlaces = 0 : 2;
            MinValue = 0;
            ToolTip = 'Specifies the quantity for a manually created package.';
            trigger OnValidate()
            var
                ScanMgt_LC: Codeunit "BET FN General Scan Mgt";
            begin
                // Fashion Scan...
                ScanMgt_LC.CheckQtyManualPackage(Rec);
            end;
        }
        field(5407509; "BET FN Quantity Packed Temp"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. Packed TMP';
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407510; "BET FN Total Volume"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Volumen';
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5407511; "BET FN Total Gross Weight"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Gross Weight';
            ObsoleteState = Removed;
            ObsoleteReason = '#1144 Pending removal - field will be removed in future.';
            ObsoleteTag = '21.1';
        }
        field(5079201; "BET FN Bill-to Customer No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Bill-to Customer No.';
            Editable = false;
            TableRelation = Customer;
            ToolTip = 'Specifies the Bill-to Customer No.';
        }
    }

    keys
    {
        key("BET FN Key1"; "BET FN Allocation Document No")
        {
        }
    }
}
