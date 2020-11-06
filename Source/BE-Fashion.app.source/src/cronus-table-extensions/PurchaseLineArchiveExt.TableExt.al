/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232572 "Purchase Line Archive Ext" extends "Purchase Line Archive"
{
    // Fashion Keys:
    // key(Key6; "Last archieved version")
    // {
    // }
    // key(Key7; "No.", Type)
    // {
    //     MaintainSIFTIndex = false;
    // }

    // Fashion Keys:  Last archieved version
    //                No.,Type
    // 
    // Fashion IC,KBS,KONSI,PROV
    // 
    // BEDAV SF 26.03.15 new fields 5079393..5079394
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // BEDAV DAN 28.02.17 5079267 Vendor Order No. von 20 --> 35
    // beterna USC 20.04.2017 Vereinheitlichung der Optionwerte und -captions von Season Type (#892)
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna MTH 25.07.18 KBS - Felder 5407830..5407833
    // beterna CLI 09.12.2018 - Feld 5712 "Product Group Code" - Property ObsoleteState von Removed auf Pending gesetzt um Fehlermeldung zu unterdrücken
    // beterna CLI 07.09.2019 #1310 Felder5407701..5407705 eingefügt
    // beterna KWE 03.01.2020 - Vendor Item No. auf Code[20] zurückgesetzt

    fields
    {
        field(5079201; "Last archieved version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last archieved version';
            Description = 'FN';
            InitValue = true;
        }
        field(5079202; "Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079204; "Ident Numbers Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            Description = 'FN';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) "Size Runs Total";
        }
        field(5079207; Size; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079214; "Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            TableRelation = "Statistic Colour";
        }
        field(5079215; Colour; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Colours Assigned"."Colour Code" WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) Colour;
        }
        field(5079217; "Lot Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Code';
            Description = 'FN';
            TableRelation = "Lot Header"."Lot Code" WHERE("Item No." = FIELD("No."));
        }
        field(5079218; "Lot Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            MinValue = 1;
        }
        field(5079219; "Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = true;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) EAN.Code WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) EAN.Code;
            ValidateTableRelation = false;
        }
        field(5079221; "Lot Quantity (Base)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
        }
        field(5079228; "Qty. to overship"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. to overship';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
        }
        field(5079229; "Qty. overshipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. overshipped';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
        }
        field(5079230; Season; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079231; "Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            Description = 'FN';
            TableRelation = "Sales Zone";
        }
        field(5079232; "Attached to Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order No.';
            Description = 'FN';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079256; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079257; "Season Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Type';
            Description = 'FN';
            OptionCaption = 'Complete Year,Summer,Winter';
            OptionMembers = "Complete Year",Summer,Winter;
        }
        field(5079260; "Cancel Posting"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Posting';
            Description = 'FN';
        }
        field(5079261; Canceled; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled';
            Description = 'FN';
        }
        field(5079262; "Cancel Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Date';
            Description = 'FN';
            Editable = false;
        }
        field(5079263; "Canceled Quantity"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Canceled Quantity';
            DecimalPlaces = 0 : 5;
            Description = 'FN';
        }
        field(5079264; "Cancel User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel User';
            Description = 'FN';
            Editable = false;
        }
        field(5079265; Brand; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Brand';
            Description = 'FN';
        }
        field(5079267; "Vendor Order No."; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Order No.';
            Description = 'FN';
        }
        field(5079270; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            Description = 'FN';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(5079280; Division; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Divison Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Division;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "Main Waregroup";
        }
        field(5079282; "Campaign No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign No.';
            Description = 'FN';
            TableRelation = Campaign;
        }
        field(5079305; "Assigned Order Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
            Description = 'FN';
        }
        field(5079306; "Attached to Item Line"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Item';
            Description = 'FN';
        }
        field(5079310; "Label Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price (LCY)';
            Description = 'FN';
        }
        field(5079311; "Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            Description = 'FN';
            TableRelation = "Label Type";
        }
        field(5079315; "Gross Sales Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            Description = 'FN';
        }
        field(5079351; FDim1; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 1".Code;
        }
        field(5079352; FDim2; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 2".Code;
        }
        field(5079353; FDim3; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 3".Code;
        }
        field(5079354; FDim4; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 4".Code;
        }
        field(5079355; FDim5; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 5".Code;
        }
        field(5079356; FDim6; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 6".Code;
        }
        field(5079357; FDim7; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 7".Code;
        }
        field(5079358; FDim8; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 8".Code;
        }
        field(5079359; FDim9; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 9".Code;
        }
        field(5079360; FDim10; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 10".Code;
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN PROV';
            TableRelation = Agent;
        }
        field(5079362; "Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            Description = 'FN PROV';
            TableRelation = Commission;
        }
        field(5079363; "No. of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count ("Doc. Commission Line Archiv" WHERE(Type = CONST(Purchase),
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
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "Order Proposal No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079368; "No. of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Description = 'FN';
            Editable = false;
        }
        field(5079370; "Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079371; "Net Outstanding Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079372; "Gross Sales Profit %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
            Editable = false;
        }
        field(5079373; "Outstanding Gross Sales Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outstanding Gross Sales Amount';
            Description = 'FN';
        }
        field(5079374; "Outst. Gross Sales Amt. (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Outst. Gross Sales Amt. (LCY)';
            Description = 'FN';
        }
        field(5079379; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079380; "Purchase Matrix"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Matrix';
            Description = 'FN';
        }
        field(5079381; "Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
            Description = 'FN';
        }
        field(5079382; "Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079383; "Cancel Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Cancel Reason Code';
            Description = 'FN';
            TableRelation = "Cancel Reason";
        }
        field(5079384; "Canceled Amount (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatType = 1;
            Caption = 'Canceled Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079386; "Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
        }
        field(5079387; "No. 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN';
        }
        field(5079388; "Created From Advice Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice Line No.';
            Description = 'FN';
        }
        field(5079389; "Created From Advice No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice No.';
            Description = 'FN';
        }
        field(5079390; "Sales Order No. Order Prop."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order No. Order Proposal';
            Description = 'FN';
            Editable = false;
            TableRelation = IF ("Drop Shipment" = CONST(true)) "Sales Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079391; "Sales Order Line No. Ord. Prop"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Order Line No. Order Proposal';
            Description = 'FN';
            Editable = false;
            TableRelation = IF ("Drop Shipment" = CONST(true)) "Sales Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                                                            "Document No." = FIELD("Sales Order No."));
        }
        field(5079393; "Posted Whs. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt No.';
            Description = 'FN für Lieferung';
            Enabled = false;
        }
        field(5079394; "Posted Whs. Receipt Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt Line No.';
            Description = 'FN für Lieferung';
            Enabled = false;
        }
        field(5079395; "Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Description = 'FN USC 15.10.15';
            Editable = true;
            TableRelation = "Vendor Colour"."Vendor Colour Code" WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5079396; "Vendor Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            Description = 'FN USC 15.10.15';
        }
        field(5232600; "IC Destination Company"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Description = 'FN IC';
            TableRelation = Company;
        }
        field(5232601; "IC Destination Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Description = 'FN IC';
        }
        field(5232602; "IC Destination No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Description = 'FN IC';
        }
        field(5232603; "IC Destination Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232604; "Posted Sales Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232605; "Posted Sales Doc. Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407701; "Source Type"; Integer)
        {

            Caption = 'Source Type';
            DataClassification = CustomerContent;
            Description = 'FN beterna CLI 07.09.2019 #1310';
        }
        field(5407702; "Source Subtype"; Integer)
        {

            Caption = 'Source Subtype';
            DataClassification = CustomerContent;
            Description = 'FN beterna CLI 07.09.2019 #1310';
        }
        field(5407703; "Source No."; Code[20])
        {

            Caption = 'Source No.';
            DataClassification = CustomerContent;
            Description = 'FN beterna CLI 07.09.2019 #1310';
        }
        field(5407704; "Source Line No."; Integer)
        {

            Caption = 'Source Line No.';
            DataClassification = CustomerContent;
            Description = 'FN beterna CLI 07.09.2019 #1310';
        }
        field(5407705; "Source Entry No."; Integer)
        {

            Caption = 'Source Entry No.';
            DataClassification = CustomerContent;
            Description = 'FN beterna CLI 07.09.2019 #1310';
        }
        field(5407830; "Component Providing Date"; Date)
        {

            Caption = 'Component Providing Date';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
        }
        field(5407831; "Component Price (LCY)"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Component Price (LCY)';
            DecimalPlaces = 0 : 5;
            Description = 'FN KBS beterna MTH 25.07.18';
            Editable = false;
        }
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
        field(5407833; "Comp. Prov. Line No."; Integer)
        {

            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
        }
    }
}
