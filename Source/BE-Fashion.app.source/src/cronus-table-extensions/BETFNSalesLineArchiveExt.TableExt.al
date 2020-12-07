/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232700 "BET FN Sales Line Archive Ext" extends "Sales Line Archive"
{
    // Fashion Keys:
    // key(Key7; "Last archieved version", "Document Type", "Document No.", Type, "No.", "Size Run", Size, Colour, "Location Code", "Order Date", Division, "Order Type (fix)", "Agent No.")
    // {
    //     SumIndexFields = Quantity, "Line Amount", "Amount (LCY)";
    // }
    // key(Key8; "Last archieved version", "Sell-to Customer No.", "Document Type", Type, "Order Date", "Item Category Code", "Location Code", Size, "No.", "Size Run", Colour)
    // {
    //     SumIndexFields = Quantity, "Line Amount", "Amount (LCY)";
    // }
    // key(Key9; "Last archieved version", "Order Date", "Agent No.", "Order Type (fix)", Type, "Sell-to Customer No.", "Document Type", Division, "Location Code", Canceled, "Cancel Date", "Item Category Code")
    // {
    //     MaintainSIFTIndex = false;
    //     SumIndexFields = Quantity, "Line Amount", "Canceled Quantity", "Amount (LCY)";
    // }

    // Fashion Keys:  Last archieved version,Document Type,Document No.,Type,No.,Size Run,Size,Colour,Location Code,Order Date,Division,Order Type (fix),Agent No.
    //                Last archieved version,Sell-to Customer No.,Document Type,Type,Order Date,Item Category Code,Location Code,Size,No.,Size Run,Colour  => Auftragseingang
    //                Last archieved version,Order Date,Agent No.,Order Type (fix),Type,Sell-to Customer No.,Document Type,Division,Location Code,Canceled,Cancel Date,Item Category Code  => Statistic
    // 
    // Fashion BC, IC, KBS, KONSI, PROV
    // 
    // BEDAV SF 28.03.15 new fields 5079415..5079416
    // BEDAV LT 11.08.15 Field 5079417
    // BEDAV USC 14.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // beterna MTH 25.07.18 KBS - Felder 5407832..5407833
    // beterna CLI 09.12.2018 - Feld 5712 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken
    // beterna CLI 05.08.19 Code-Isolierung: - FN-Funktion "DeleteCommissionLines_FN" in COD5138730 "Sales Line Archive Functions" ausgelagert, Funktionsaufruf angepasst
    // beterna KWE 16.08.2019 - OnDelete() FN-Code in COD5232649 ausgelagert

    fields
    {
        field(5079201; "BET FN Last Archived Version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last archieved version';
            Description = 'FN';
            InitValue = true;
        }
        field(5079202; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) "BET FN Size Runs Total";
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("BET FN Size Run"));
        }
        field(5079214; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 14.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 14.10.15 Code10 => Code35';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "BET FN Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) "BET FN Colour";
        }
        field(5079217; "BET FN Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            Description = 'FN';
            TableRelation = "BET FN Lot Header"."Lot Code" WHERE("Item No." = FIELD("No."));
        }
        field(5079218; "BET FN Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 0;
            Description = 'FN';
        }
        field(5079219; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            Description = 'FN';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "BET FN EAN".Code WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) "BET FN EAN".Code;
            ValidateTableRelation = false;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079256; "BET FN Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079265; "BET FN Brand"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'FN';
        }
        field(5079270; "BET FN Order Type Variable"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            Description = 'FN';
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Sale));
        }
        field(5079280; "BET FN Division"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Division";
        }
        field(5079281; "BET FN Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "BET FN Main Waregroup";
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
            Description = 'FN';
        }
        field(5079315; "BET FN Gross Sales Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            Description = 'FN';
        }
        field(5079351; "BET FN FDim1"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 1".Code;
        }
        field(5079352; "BET FN FDim2"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 2".Code;
        }
        field(5079353; "BET FN FDim3"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 3".Code;
        }
        field(5079354; "BET FN FDim4"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 4".Code;
        }
        field(5079355; "BET FN FDim5"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 5".Code;
        }
        field(5079356; "BET FN FDim6"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 6".Code;
        }
        field(5079357; "BET FN FDim7"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 7".Code;
        }
        field(5079358; "BET FN FDim8"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 8".Code;
        }
        field(5079359; "BET FN FDim9"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 9".Code;
        }
        field(5079360; "BET FN FDim10"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            Description = 'FN';
            TableRelation = "BET FN Fashion Dimension 10".Code;
        }
        field(5079361; "BET FN Agent No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN PROV';
            TableRelation = "BET FN Agent";
        }
        field(5079362; "BET FN Option Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order';
            Description = 'FN';
        }
        field(5079363; "BET FN Option Order End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Option Order End Date';
            Description = 'FN';
        }
        field(5079364; "BET FN Customer Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Type';
            Description = 'FN';
            OptionCaption = 'Whole Sale Customer,Retail Customer,Agent,Sub Agent,Licence Partner,Franchise Partner';
            OptionMembers = "Whole Sale Customer","Retail Customer",Agent,"Sub Agent","Licence Partner","Franchise Partner";
        }
        field(5079365; "BET FN Business Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Business Type';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Whole Sale,Retail';
            OptionMembers = "Whole Sale",Retail;
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            Description = 'FN PROV';
            TableRelation = "BET FN Commission";
        }
        field(5079368; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Document Comm Ln Arch" WHERE(Type = CONST(Sale),
                                                                     "Document Type" = FIELD("Document Type"),
                                                                     "Document No." = FIELD("Document No."),
                                                                     "Document Line No." = FIELD("Line No."),
                                                                     "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence"),
                                                                     "Version No." = FIELD("Version No.")));
            Caption = 'No. of Commission Lines';
            Description = 'FN PROV';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079376; "BET FN Order Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Date';
            Description = 'FN';
        }
        field(5079377; "BET FN Canceled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            Description = 'FN';
        }
        field(5079378; "BET FN Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Description = 'FN';
            Editable = false;
        }
        field(5079379; "BET FN Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            Description = 'FN';
            Editable = false;
        }
        field(5079380; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
            Description = 'FN';
        }
        field(5079381; "BET FN Quantity To Package"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
        }
        field(5079382; "BET FN Quantity To Pkg Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to Pack (Base)';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
            Editable = false;
        }
        field(5079385; "BET FN Block Order Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order Quantity';
            Description = 'FN';
        }
        field(5079386; "BET FN Attached To Blk Ord No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order No.';
            Description = 'FN';
            TableRelation = "Sales Line"."Document No." WHERE("Document Type" = CONST(Order));
        }
        field(5079387; "BET FN Attached To Blk Ord Ln"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Block Order Line';
            Description = 'FN';
            TableRelation = "Sales Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                           "Document No." = FIELD("Blanket Order No."));
        }
        field(5079388; "BET FN Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            Description = 'FN';
            TableRelation = "BET FN Cancel Reason";
        }
        field(5079389; "BET FN Canceled Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079390; "BET FN Substitute Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order No.';
            Description = 'FN';
            TableRelation = "Sales Header"."No." WHERE("Document Type" = CONST(Order),
                                                        "No." = FIELD("BET FN Substitute Order No"));
        }
        field(5079391; "BET FN Substitute Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Substitute Order Line No.';
            Description = 'FN';
        }
        field(5079392; "BET FN From Return Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order No.';
            Description = 'FN';
            TableRelation = "Sales Header" WHERE("Document Type" = CONST("Return Order"),
                                                  "No." = FIELD("BET FN From Return Order No"));
        }
        field(5079393; "BET FN From Return Order Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'From Return Order Line No.';
            Description = 'FN';
        }
        field(5079394; "BET FN Last Modn User ID"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification User ID';
            Description = 'FN';
            Editable = false;
        }
        field(5079395; "BET FN Last Modification Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Date';
            Description = 'FN';
            Editable = false;
        }
        field(5079396; "BET FN Last Modification Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modification Time';
            Description = 'FN';
            Editable = false;
        }
        field(5079397; "BET FN Price From Sales Inv No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. No.';
            Description = 'FN';
            Editable = false;
            TableRelation = "Sales Invoice Header";
        }
        field(5079398; "BET FN Pr Frm Sales Inv Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Price from Sls. Inv. Line No.';
            Description = 'FN';
            Editable = false;
            TableRelation = "Sales Invoice Line"."Line No." WHERE("Document No." = FIELD("BET FN Price From Sales Inv No"));
        }
        field(5079399; "BET FN Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079400; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079401; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 14.10.15 Text30 => Text50';
            Editable = false;
        }
        field(5079403; "BET FN Latest Shipment Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Latest Shipment Date';
            Description = 'FN';
        }
        field(5079404; "BET FN Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Description = 'FN';
            Editable = false;
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
        }
        field(5079405; "BET FN Priority"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
            Description = 'FN';
        }
        field(5079406; "BET FN Block Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Block Order';
            Description = 'FN';
        }
        field(5079407; "BET FN Suggested Retail Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Suggested Retail Price';
            Description = 'FN';
        }
        field(5079408; "BET FN Invoice Disc Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079409; "BET FN Ship To Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Code';
            Description = 'FN';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("Sell-to Customer No."));
        }
        field(5079410; "BET FN Ship To Cntry Rgn Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Ship-to Country/Region Code';
            Description = 'FN';
            TableRelation = "Country/Region";
        }
        field(5079411; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN';
        }
        field(5079413; "BET FN Discount Amount Gs LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Amount Gross (LCY)';
            Description = 'FN';
        }
        field(5079414; "BET FN Real Gs Sales Pr LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Realized Gross Sales Price (L.';
            Description = 'FN';
        }
        field(5079415; "BET FN Posted Whse Shpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. No.';
            Description = 'FN für Lieferung';
            Enabled = false;
        }
        field(5079416; "BET FN Posted Whse Shpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Shipm. Line No.';
            Description = 'FN für Lieferung';
            Enabled = false;
        }
        field(5079417; "BET FN Return Reason Desc"; Text[100])
        {

            CalcFormula = Lookup("Return Reason".Description WHERE(Code = FIELD("Return Reason Code")));
            Caption = 'Return Reason Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5232600; "BET FN Intercompany Source Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Company';
            Description = 'FN IC';
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Src Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Subtype';
            Description = 'FN IC';
        }
        field(5232602; "BET FN Intercompany Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source No.';
            Description = 'FN IC';
        }
        field(5232603; "BET FN Intercompany Src Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Source Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407541; "BET FN Returned Sales Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Returned Sales Order No.';
            Description = 'FN BE.Commerce';
        }
        field(5407542; "BET FN Retd Sales Ord Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Returned Sales Order Line No.';
            Description = 'FN BE.Commerce';
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407832; "BET FN Component Prov Doc No"; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "BET FN Component Providing Hdr"."No.";
        }
        field(5407833; "BET FN Component Prov Line No"; Integer)
        {

            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
        }
    }
}
