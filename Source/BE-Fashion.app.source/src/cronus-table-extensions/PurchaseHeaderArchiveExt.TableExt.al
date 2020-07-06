tableextension 5232569 "Purchase Header Archive Ext" extends "Purchase Header Archive"
{
    // Fashion IC, KBS, NOS, OV, ProcessChain, PROV
    // 
    // BEDAV BL 27.05.2016 : alte EDI Felder 5079440 - 5079444 gelöscht, Source Felder 5079493 - 5079495 eingefügt
    // FN beterna FD 09.03.17  - #867 Agentur-/Werkverwaltung
    //                         - Neue Felder 5407710..5407720
    // FN beterna FD 23.05.17  - Felder aus Agentur-/Werkverwaltung ausgelagert und hier auf FlowField umgestellt
    // beterna MTH 25.07.18 KBS Feld 5407832"Comp. Prov. Document No."
    // beterna TK 13.06.19 #970 Discount % Felder auf 1:2 und Gesamtrabatt % auf 1:5 geändert

    fields
    {
        field(5079201; "Last archieved version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Last archieved version';
            Description = 'FN';
            InitValue = true;
        }
        field(5079229; "Whse. Receipt No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Whse. Receipt No.';
            Description = 'FN';
        }
        field(5079231; "Direct Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Direct Order';
            Description = 'FN';
        }
        field(5079232; "Attached to Order No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Attached to Order No.';
            Description = 'FN';
            Editable = false;
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
        }
        field(5079255; "Supplier Condition"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Supplier Condition';
            Description = 'FN';
            TableRelation = "Supplier Condition".Code WHERE("Source No." = FIELD("Buy-from Vendor No."),
                                                             Type = CONST(Vendor));
        }
        field(5079256; "Order Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Season Code';
            Description = 'FN';
            TableRelation = Season;
        }
        field(5079257; "Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            Description = 'FN';
            InitValue = "Chain Discount";
            OptionCaption = 'Addition,Chain Discount';
            OptionMembers = Addition,"Chain Discount";
        }
        field(5079258; "1. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '1. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079259; "2. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '2. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079260; "3. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '3. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079261; "4. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '4. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079262; "5. Discount %"; Decimal)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = '5. Discount %';
            DecimalPlaces = 1 : 2;
            Description = 'FN';
        }
        field(5079263; "Total Disount %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Total Disount %';
            DecimalPlaces = 1 : 5;
            Description = 'FN';
        }
        field(5079264; "Valuta Days"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Days';
            Description = 'FN';
        }
        field(5079265; "Valuta Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Valuta Date';
            Description = 'FN';
        }
        field(5079270; "Order Type (variable)"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (variable)';
            Description = 'FN';
            TableRelation = "Order Type".Code WHERE(Type = CONST(Purchase));
        }
        field(5079360; "Created from Commission"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from Commission';
            Description = 'FN PROV';
        }
        field(5079361; "Agent No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agent No.';
            Description = 'FN PROV';
            TableRelation = Agent;
        }
        field(5079366; "Order Type (fix)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Order Type (fix)';
            Description = 'FN';
            OptionCaption = ' ,Preorder,Immediatly Order,Sample,Special';
            OptionMembers = " ",Preorder,"Immediatly Order",Sample,Special;
        }
        field(5079367; "Replenishment No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Replenishment No.';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079368; "No. of Order"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079369; "NOS Order"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'NOS Order';
            Description = 'FN NOS';
            Editable = false;
        }
        field(5079382; "Purchase Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Type';
            Description = 'FN';
            OptionCaption = 'Default,Consigned Goods';
            OptionMembers = Default,"Consigned Goods";
        }
        field(5079400; "Vendor Labelling"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Vendor Labelling';
            Description = 'FN';
        }
        field(5079445; "EDI Order No. Vendor"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Order No. Vendor';
            Description = 'FN EDI';
        }
        field(5079446; "EDI Number Order Verification"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'EDI Number Order Verification';
            Description = 'FN EDI';
        }
        field(5079447; "Total Quantity Items"; Decimal)
        {

            CalcFormula = Sum ("Purchase Line".Quantity WHERE("Document Type" = FIELD("Document Type"),
                                                              "Document No." = FIELD("No."),
                                                              Type = CONST(Item)));
            Caption = 'Total Quantity Items';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079448; "Total Outst. Quantity Items"; Decimal)
        {

            CalcFormula = Sum ("Purchase Line"."Outstanding Quantity" WHERE("Document Type" = FIELD("Document Type"),
                                                                            "Document No." = FIELD("No."),
                                                                            Type = CONST(Item)));
            Caption = 'Total Outst. Quantity Items';
            DecimalPlaces = 0 : 3;
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079449; "Shipping Agent Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Code';
            Description = 'FN';
            TableRelation = "Shipping Agent";
        }
        field(5079450; "Shipping Agent Service Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Agent Service Code';
            Description = 'FN';
            TableRelation = "Shipping Agent Services".Code WHERE("Shipping Agent Code" = FIELD("Shipping Agent Code"));
        }
        field(5079451; "Shipment Date Ex Work"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipment Date Ex Work';
            Description = 'FN';
        }
        field(5079452; Depository; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Depository';
            Description = 'FN';
        }
        field(5079453; "Deleted manually"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Deleted manually';
            Description = 'FN';
        }
        field(5079454; "Created From Advice No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From Advice No.';
            Description = 'FN';
        }
        field(5079460; "Shipping Date (ETD)"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Shipping Date (ETD)';
            Description = 'FN ProcessChain';
        }
        field(5079490; "Payment Terms Description"; Text[100])
        {

            CalcFormula = Lookup ("Payment Terms".Description WHERE(Code = FIELD("Payment Terms Code")));
            Caption = 'Payment Terms Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079491; "Shipment Method Description"; Text[100])
        {

            CalcFormula = Lookup ("Shipment Method".Description WHERE(Code = FIELD("Shipment Method Code")));
            Caption = 'Shipment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079492; "Payment Method Description"; Text[100])
        {

            CalcFormula = Lookup ("Payment Method".Description WHERE(Code = FIELD("Payment Method Code")));
            Caption = 'Payment Method Description';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079493; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Description = 'BEDAV BL 27.05.2016';
            Editable = false;
        }
        field(5079494; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Description = 'BEDAV BL 27.05.2016';
            Editable = false;
        }
        field(5079495; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Description = 'BEDAV BL 27.05.2016';
            Editable = false;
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
        field(5232603; "Created from IC Inbox Trans."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Created from IC Inbox Trans.';
            Description = 'FN IC';
        }
        field(5232604; "IC Transaction No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'IC Transaction No.';
            Description = 'FN IC';
            Editable = false;
        }
        field(5232711; "Order Proposal No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Order Proposal No.';
            Description = 'FN OV';
            Editable = false;
            TableRelation = "Order Proposal Header"."No.";
        }
        field(5407710; "Agency No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Agency No.';
            Description = 'FN beterna FD 09.03.17';
            TableRelation = "Agencies Assigned"."Agency No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407711; "Agency Name"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency Name" WHERE("Document Type" = FIELD("Document Type"),
                                                                                       "No." = FIELD("No."),
                                                                                       "Version No." = FIELD("Version No."),
                                                                                       "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agency Name';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407712; "Agency Name 2"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency Name 2" WHERE("Document Type" = FIELD("Document Type"),
                                                                                         "No." = FIELD("No."),
                                                                                         "Version No." = FIELD("Version No."),
                                                                                         "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agency Name 2';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407713; "Agency Address"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency Address" WHERE("Document Type" = FIELD("Document Type"),
                                                                                          "No." = FIELD("No."),
                                                                                          "Version No." = FIELD("Version No."),
                                                                                          "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agency Address';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407714; "Agency Address 2"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency Address 2" WHERE("Document Type" = FIELD("Document Type"),
                                                                                            "No." = FIELD("No."),
                                                                                            "Version No." = FIELD("Version No."),
                                                                                            "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agency Address 2';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407715; "Agency City"; Text[30])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency City" WHERE("Document Type" = FIELD("Document Type"),
                                                                                       "No." = FIELD("No."),
                                                                                       "Version No." = FIELD("Version No."),
                                                                                       "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agency City';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407716; "Agency Post Code"; Code[20])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency Post Code" WHERE("Document Type" = FIELD("Document Type"),
                                                                                            "No." = FIELD("No."),
                                                                                            "Version No." = FIELD("Version No."),
                                                                                            "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agency Post Code';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407717; "Agency County"; Text[30])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency County" WHERE("Document Type" = FIELD("Document Type"),
                                                                                         "No." = FIELD("No."),
                                                                                         "Version No." = FIELD("Version No."),
                                                                                         "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agency County';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407718; "Agency Country/Region Code"; Code[10])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Agency Country/Region Code" WHERE("Document Type" = FIELD("Document Type"),
                                                                                                      "No." = FIELD("No."),
                                                                                                      "Version No." = FIELD("Version No."),
                                                                                                      "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Agentur Länder-/Regionscode';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407719; "Factory No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Factory No.';
            Description = 'FN beterna FD 09.03.17';
            TableRelation = "Factories Assigned"."Factory No." WHERE("Vendor No." = FIELD("Buy-from Vendor No."));
        }
        field(5407720; "Factory Name"; Text[50])
        {

            CalcFormula = Lookup ("Purch. Header Archive Extended"."Factory Name" WHERE("Document Type" = FIELD("Document Type"),
                                                                                        "No." = FIELD("No."),
                                                                                        "Version No." = FIELD("Version No."),
                                                                                        "Doc. No. Occurrence" = FIELD("Doc. No. Occurrence")));
            Caption = 'Factory Name';
            Description = 'FN beterna FD 23.05.17 FlowField';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5407832; "Comp. Prov. Document No."; Code[20])
        {

            Caption = 'Comp. Document No.';
            DataClassification = CustomerContent;
            Description = 'FN KBS beterna MTH 25.07.18';
            TableRelation = "Component Providing Header"."No.";
        }
    }
}
