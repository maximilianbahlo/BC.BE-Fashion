tableextension 5232567 "Purch. Rcpt. Line Ext" extends "Purch. Rcpt. Line"
{
    // Fashion Key:
    // key(Key7; "No.", Type)
    // {
    // }

    // Fashion Keys: No.,Type
    // 
    // Fashion IC,KBS,KONSI,PROV
    // 
    // BEDAV SF 26.03.15 new fields 5079393..5079394
    // BEDAV USC 15.10.15 Anpassungen an neues Farbdatenmodell
    // BEDAV SF 22.02.16 new fields 5079202..5079203
    // BEDAV USC 05.04.16 Key angelegt: No.,Type
    // BEDAV FD 31.01.17 #656 CaptionClass bei FDim1 .. FDim10
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna MTH 25.07.18 KBS - Felder 5407830..5407833
    // beterna CLI 19.10.2018 - #1227 Auslösen von Events nur wenn EK-Zeilen erstellt werden
    // beterna CLI 12.08.2019 - Merge BC140RTM auf BC140CU2
    // beterna KWE 09.09.2019 - Vendor Item No. - OnValidate() in COD5407847 ausgelagert
    //                        - "PostedWhseRcptShown_FN" in COD5232586 ausgelagert

    fields
    {
        field(5079202; "Amount (LCY)"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Description = 'FN BEDAV SF 22.02.16';
            Editable = false;
        }
        field(5079203; Amount; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
            Description = 'FN BEDAV SF 22.02.16';
            Editable = false;
        }
        field(5079204; "Ident Numbers Type"; Option)
        {
            Caption = 'Ident Numbers Type';
            Description = 'FN';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
        }
        field(5079205; "Size Run"; Code[10])
        {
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
            Caption = 'Size';
            Description = 'FN';
            TableRelation = "Sizes Assigned".Size WHERE("Size Run" = FIELD("Size Run"));
        }
        field(5079214; "Statistic Colour Code"; Code[10])
        {
            Caption = 'Statistic Colour Code';
            Description = 'FN BEDAV USC 15.10.15';
            TableRelation = "Statistic Colour";
        }
        field(5079215; Colour; Code[35])
        {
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
            Caption = 'Lot Code';
            Description = 'FN';
            TableRelation = "Lot Header"."Lot Code" WHERE("Item No." = FIELD("No."));
        }
        field(5079218; "Lot Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            MinValue = 1;
        }
        field(5079219; "Colour Description"; Text[50])
        {
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = true;
        }
        field(5079220; "EAN-Code"; Code[20])
        {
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
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
        }
        field(5079225; "Whse. Receipt No."; Code[20])
        {
            Caption = 'Whse. Receipt No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079226; "Consign. Invoice Qty. (Base)"; Decimal)
        {
            CalcFormula = Sum ("Purchase Line"."Outstanding Qty. (Base)" WHERE("Document Type" = CONST(Invoice),
                                                                               "Receipt No." = FIELD("Document No."),
                                                                               "Receipt Line No." = FIELD("Line No.")));
            Caption = 'Consign. Invoice Qty. (Base)';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079227; "Advertised Quantity"; Decimal)
        {
            CalcFormula = Sum ("Warehouse Receipt Line"."Qty. to Receive" WHERE("Source Type" = CONST(39),
                                                                                "Source Subtype" = CONST("1"),
                                                                                "Source No." = FIELD("Document No."),
                                                                                "Source Document" = CONST("Purchase Order"),
                                                                                "Source Line No." = FIELD("Line No.")));
            Caption = 'Advertised Quantity';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079228; "Qty. to overship"; Decimal)
        {
            Caption = 'Qty. overshipde';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
        }
        field(5079229; "Qty. overshipped"; Decimal)
        {
            Caption = 'Qty. overshipped';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
        }
        field(5079230; Season; Code[10])
        {
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079231; "Sales Zone"; Code[10])
        {
            Caption = 'Sales Zone Code';
            Description = 'FN';
            TableRelation = "Sales Zone";
        }
        field(5079232; "Attached to Order No."; Code[20])
        {
            Caption = 'Attached to Order No.';
            Description = 'FN';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079256; "Order Season"; Code[10])
        {
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079265; Brand; Code[10])
        {
            Caption = 'Brand';
            Description = 'FN';
        }
        field(5079270; "Order Type (variable)"; Code[10])
        {
            Caption = 'Order Type (variable)';
            Description = 'FN';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(5079280; Division; Code[10])
        {
            Caption = 'Divison Code';
            Description = 'FN';
            Editable = false;
            TableRelation = Division;
        }
        field(5079281; "Main Waregroup"; Code[10])
        {
            Caption = 'Main Waregroup Code';
            Description = 'FN';
            Editable = false;
            TableRelation = "Main Waregroup";
        }
        field(5079282; "Campaign No."; Code[20])
        {
            Caption = 'Campaign No.';
            Description = 'FN';
            TableRelation = Campaign;
        }
        field(5079305; "Assigned Order Line No."; Integer)
        {
            Caption = 'Assigned Order Line No.';
            Description = 'FN';
        }
        field(5079310; "Label Price (LCY)"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price';
            Description = 'FN';
        }
        field(5079311; "Label Type"; Code[10])
        {
            Caption = 'Label Type';
            Description = 'FN';
            TableRelation = "Label Type";
        }
        field(5079315; "Gross Sales Price (LCY)"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Gross Sales Price (LCY)';
            Description = 'FN';
        }
        field(5079351; FDim1; Code[20])
        {
            CaptionClass = '12,1,1';
            Caption = 'Fashion Dimension 1 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 1".Code;
        }
        field(5079352; FDim2; Code[20])
        {
            CaptionClass = '12,2,1';
            Caption = 'Fashion Dimension 2 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 2".Code;
        }
        field(5079353; FDim3; Code[20])
        {
            CaptionClass = '12,3,1';
            Caption = 'Fashion Dimension 3 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 3".Code;
        }
        field(5079354; FDim4; Code[20])
        {
            CaptionClass = '12,4,1';
            Caption = 'Fashion Dimension 4 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 4".Code;
        }
        field(5079355; FDim5; Code[20])
        {
            CaptionClass = '12,5,1';
            Caption = 'Fashion Dimension 5 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 5".Code;
        }
        field(5079356; FDim6; Code[20])
        {
            CaptionClass = '12,6,1';
            Caption = 'Fashion Dimension 6 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 6".Code;
        }
        field(5079357; FDim7; Code[20])
        {
            CaptionClass = '12,7,1';
            Caption = 'Fashion Dimension 7 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 7".Code;
        }
        field(5079358; FDim8; Code[20])
        {
            CaptionClass = '12,8,1';
            Caption = 'Fashion Dimension 8 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 8".Code;
        }
        field(5079359; FDim9; Code[20])
        {
            CaptionClass = '12,9,1';
            Caption = 'Fashion Dimension 9 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 9".Code;
        }
        field(5079360; FDim10; Code[20])
        {
            CaptionClass = '12,10,1';
            Caption = 'Fashion Dimension 10 Code';
            Description = 'FN';
            TableRelation = "Fashion Dimension 10".Code;
        }
        field(5079361; "Agent No."; Code[20])
        {
            Caption = 'Agent No.';
            Description = 'FN PROV';
            TableRelation = Agent;
        }
        field(5079362; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            Description = 'FN PROV';
            TableRelation = Commission;
        }
        field(5079363; "No. of Commission Lines"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count ("Posted Doc. Commission Line" WHERE(Type = CONST(Purchase),
                                                                     "Posted Document No." = FIELD("Document No."),
                                                                     "Posted Document Line No." = FIELD("Line No.")));
            Caption = 'No. of Commission Lines';
            Description = 'FN PROV';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079366; "Order Type (fix)"; Option)
        {
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079370; "Net Outstanding Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079371; "Net Outstanding Amount (LCY)"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079372; "Gross Sales Profit %"; Decimal)
        {
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
            Editable = false;
        }
        field(5079379; "Purchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079380; "Purchase Matrix"; Boolean)
        {
            Caption = 'Purchase Matrix';
            Description = 'FN';
        }
        field(5079381; "Due Date"; Date)
        {
            Caption = 'Due Date';
            Description = 'FN';
        }
        field(5079382; "Purchase Type"; Option)
        {
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079386; "Shipment Date Ex Work"; Date)
        {
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
        }
        field(5079387; "No. 2"; Code[20])
        {
            Caption = 'No. 2';
            Description = 'FN';
        }
        field(5079393; "Posted Whs. Receipt No."; Code[20])
        {
            Caption = 'Posted Whs. Receipt No.';
            Description = 'FN für Lieferung';
        }
        field(5079394; "Posted Whs. Receipt Line No."; Integer)
        {
            Caption = 'Posted Whs. Receipt Line No.';
            Description = 'FN für Lieferung';
        }
        field(5079395; "Vendor Colour Code"; Code[35])
        {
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
            Caption = 'Vendor Colour Description';
            Description = 'FN USC 15.10.15';
        }
        field(5079440; "Vendor Shipment No."; Code[35])
        {
            Caption = 'Vendor Shipment No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079441; "Quantity in Invoice"; Decimal)
        {
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Description = 'FN';

            trigger OnValidate()
            begin
                "Complete in Invoice" := "Quantity in Invoice" = Quantity;
            end;
        }
        field(5079442; "Complete in Invoice"; Boolean)
        {
            Caption = 'Complete in Invoice';
            Description = 'FN';
        }
        field(5079480; "Currency Code Normal"; Code[10])
        {
            Caption = 'Currency Code Normal';
            Description = 'FN';
        }
        field(5232600; "IC Destination Company"; Text[30])
        {
            Caption = 'IC Destination Company';
            Description = 'FN';
            TableRelation = Company;
        }
        field(5232601; "IC Destination Subtype"; Option)
        {
            Caption = 'IC Destination Subtype';
            Description = 'FN IC';
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(5232602; "IC Destination No."; Code[20])
        {
            Caption = 'IC Destination No.';
            Description = 'FN IC';
        }
        field(5232603; "IC Destination Line No."; Integer)
        {
            Caption = 'IC Destination Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232604; "Shipment No."; Code[20])
        {
            Caption = 'Shipment No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232605; "Shipment Line No."; Integer)
        {
            Caption = 'Shipment Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232606; "Posted Sales Doc. No."; Code[20])
        {
            Caption = 'Posted Sales Doc. No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232607; "Posted Sales Doc. Line No."; Integer)
        {
            Caption = 'Posted Sales Doc. Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407700; "Retail Consigment Type"; Option)
        {
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407701; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407702; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407703; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407704; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407705; "Source Entry No."; Integer)
        {
            Caption = 'Source Entry No.';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407706; "Phys. Inventory"; Boolean)
        {
            Caption = 'Phys. Inventory';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            Editable = false;
        }
        field(5407707; "Phys. Inventory Doc. No."; Code[20])
        {
            Caption = 'Phys. Inventory Doc. No.';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            Editable = false;
        }
        field(5407708; "Phys. Qty. (Calculated)"; Decimal)
        {
            Caption = 'Qty. (Calculated)';
            DecimalPlaces = 0 : 5;
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            Editable = false;
        }
        field(5407709; "Phys. Qty. (Phys. Inventory)"; Decimal)
        {
            Caption = 'Qty. (Phys. Inventory)';
            DecimalPlaces = 0 : 5;
            Description = 'FN KONSI BEDAV CZ 12.02.16';
        }
        field(5407830; "Component Providing Date"; Date)
        {
            Caption = 'Component Providing Date';
            DataClassification = ToBeClassified;
            Description = 'FN KBS beterna MTH 25.07.18';
        }
        field(5407831; "Component Price (LCY)"; Decimal)
        {
            BlankZero = true;
            Caption = 'Component Price (LCY)';
            DecimalPlaces = 0 : 5;
            Description = 'FN KBS beterna MTH 25.07.18';
            Editable = false;
        }
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {
            Caption = 'Comp. Document No.';
            DataClassification = ToBeClassified;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
        field(5407833; "Comp. Prov. Line No."; Integer)
        {
            Caption = 'Purch. Comp. Document Line No.';
            DataClassification = ToBeClassified;
            Description = 'FN KBS beterna MTH 25.07.18';
        }
    }
}
