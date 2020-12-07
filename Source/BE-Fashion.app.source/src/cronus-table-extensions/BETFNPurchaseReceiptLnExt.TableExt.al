/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5232567 "BET FN Purchase Receipt Ln Ext" extends "Purch. Rcpt. Line"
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
        field(5079202; "BET FN Amount LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount (LCY)';
            Description = 'FN BEDAV SF 22.02.16';
            Editable = false;
        }
        field(5079203; "BET FN Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
            Description = 'FN BEDAV SF 22.02.16';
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
            Description = 'FN BEDAV USC 15.10.15';
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            Description = 'FN BEDAV USC 15.10.15 Code10 => Code35';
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
            BlankZero = true;
            Caption = 'Lot Quantity';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            MinValue = 1;
        }
        field(5079219; "BET FN Colour Description"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Description';
            Description = 'FN BEDAV USC 15.10.15 Text30 => Text50';
            Editable = true;
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN-Code';
            Description = 'FN';
            TableRelation = IF (Type = CONST(Item),
                                "No." = FILTER(<> '')) "BET FN EAN".Code WHERE("Item No." = FIELD("No."))
            ELSE
            IF (Type = CONST(Item),
                                         "No." = FILTER(= '')) "BET FN EAN".Code;
            ValidateTableRelation = false;
        }
        field(5079221; "BET FN Lot Quantity Base"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Lot Quantity (Base)';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
        }
        field(5079225; "BET FN Warehouse Receipt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079226; "BET FN Consgt Inv Qty Base"; Decimal)
        {

            CalcFormula = Sum("Purchase Line"."Outstanding Qty. (Base)" WHERE("Document Type" = CONST(Invoice),
                                                                               "Receipt No." = FIELD("Document No."),
                                                                               "Receipt Line No." = FIELD("Line No.")));
            Caption = 'Consign. Invoice Qty. (Base)';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079227; "BET FN Advertised Quantity"; Decimal)
        {

            CalcFormula = Sum("Warehouse Receipt Line"."Qty. to Receive" WHERE("Source Type" = CONST(39),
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
        field(5079228; "BET FN Quantity To Overship"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. overshipde';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
        }
        field(5079229; "BET FN Quantity Overshipped"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. overshipped';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
        }
        field(5079230; "BET FN Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Season Code';
            Description = 'FN';
            TableRelation = "BET FN Season";
        }
        field(5079231; "BET FN Sales Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Zone Code';
            Description = 'FN';
            TableRelation = "BET FN Sales Zone";
        }
        field(5079232; "BET FN Attached To Order No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order No.';
            Description = 'FN';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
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
            TableRelation = "BET FN Order Type".Code WHERE(Type = CONST(Purchase));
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
        field(5079282; "BET FN Campaign No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Campaign No.';
            Description = 'FN';
            TableRelation = Campaign;
        }
        field(5079305; "BET FN Assigned Order Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Assigned Order Line No.';
            Description = 'FN';
        }
        field(5079310; "BET FN Label Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Label Price';
            Description = 'FN';
        }
        field(5079311; "BET FN Label Type"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Label Type';
            Description = 'FN';
            TableRelation = "BET FN Label Type";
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
        field(5079362; "BET FN Commission Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Commission Code';
            Description = 'FN PROV';
            TableRelation = "BET FN Commission";
        }
        field(5079363; "BET FN No Of Commission Lines"; Integer)
        {

            BlankZero = true;
            CalcFormula = Count("BET FN Posted Document Comm Ln" WHERE(Type = CONST(Purchase),
                                                                     "Posted Document No." = FIELD("Document No."),
                                                                     "Posted Document Line No." = FIELD("Line No.")));
            Caption = 'No. of Commission Lines';
            Description = 'FN PROV';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079366; "BET FN Order Type Fix"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079370; "BET FN Net Outstanding Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount';
            Description = 'FN';
            Editable = false;
        }
        field(5079371; "BET FN Net Outstanding Amt LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Net Outstanding Amount (LCY)';
            Description = 'FN';
            Editable = false;
        }
        field(5079372; "BET FN Gross Sales Profit Pctg"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Gross Sales Profit %';
            DecimalPlaces = 1 : 1;
            Description = 'FN';
            Editable = false;
        }
        field(5079379; "BET FN Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'FN, beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser";
        }
        field(5079380; "BET FN Purchase Matrix"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Matrix';
            Description = 'FN';
        }
        field(5079381; "BET FN Due Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Due Date';
            Description = 'FN';
        }
        field(5079382; "BET FN Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079386; "BET FN Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
        }
        field(5079387; "BET FN No 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. 2';
            Description = 'FN';
        }
        field(5079393; "BET FN Posted Whse Rcpt No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt No.';
            Description = 'FN für Lieferung';
        }
        field(5079394; "BET FN Posted Whse Rcpt Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Whs. Receipt Line No.';
            Description = 'FN für Lieferung';
        }
        field(5079395; "BET FN Vendor Colour Code"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Code';
            Description = 'FN USC 15.10.15';
            Editable = true;
            TableRelation = "BET FN Vendor Colour"."Vendor Colour Code" WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5079396; "BET FN Vendor Colour Desc"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Colour Description';
            Description = 'FN USC 15.10.15';
        }
        field(5079440; "BET FN Vendor Shipment No"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Shipment No.';
            Description = 'FN';
            Editable = false;
        }
        field(5079441; "BET FN Quantity In Invoice"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity in Invoice';
            DecimalPlaces = 0 : 5;
            Description = 'FN';

            trigger OnValidate()
            begin
                "BET FN Complete In Invoice" := "BET FN Quantity In Invoice" = Quantity;
            end;
        }
        field(5079442; "BET FN Complete In Invoice"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Complete in Invoice';
            Description = 'FN';
        }
        field(5079480; "BET FN Currency Code Normal"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Currency Code Normal';
            Description = 'FN';
        }
        field(5232600; "BET FN Intercompany Dest Co"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Company';
            Description = 'FN';
            TableRelation = Company;
        }
        field(5232601; "BET FN Intercompany Dest Subt"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Subtype';
            Description = 'FN IC';
        }
        field(5232602; "BET FN Intercompany Dest No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination No.';
            Description = 'FN IC';
        }
        field(5232603; "BET FN Intercompany Dest Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Destination Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232604; "BET FN Shipment No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232605; "BET FN Shipment Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232606; "BET FN Posted Sales Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232607; "BET FN Posted Sales Doc Ln No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Sales Doc. Line No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5407700; "BET FN Retail Consignment Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consigment Type';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            OptionCaption = ' ,Consignment (Inventory),Consignment (No Inventory)';
            OptionMembers = " ","Consignment (Inventory)","Consignment (No Inventory)";
        }
        field(5407701; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407702; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407703; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407704; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407705; "BET FN Source Entry No"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Entry No.';
            Description = 'FN BEDAV CZ 12.02.16';
        }
        field(5407706; "BET FN Physical Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            Editable = false;
        }
        field(5407707; "BET FN Physical Invt Doc No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Phys. Inventory Doc. No.';
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            Editable = false;
        }
        field(5407708; "BET FN Physical Quantity Calcd"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. (Calculated)';
            DecimalPlaces = 0 : 5;
            Description = 'FN KONSI BEDAV CZ 12.02.16';
            Editable = false;
        }
        field(5407709; "BET FN Physical Qty Phys Invt"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Qty. (Phys. Inventory)';
            DecimalPlaces = 0 : 5;
            Description = 'FN KONSI BEDAV CZ 12.02.16';
        }
        field(5407830; "BET FN Component Providing D"; Date)
        {

            Caption = 'Component Providing Date';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
        }
        field(5407831; "BET FN Component Price LCY"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Component Price (LCY)';
            DecimalPlaces = 0 : 5;
            Description = 'FN KBS beterna MTH 25.07.18';
            Editable = false;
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
