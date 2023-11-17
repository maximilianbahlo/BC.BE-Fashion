/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5232729 "BET FN Shpg Agt Lbl Buf Ln"
{
    Caption = 'Shipping Agent Label Buffer Line';
    TableType = Temporary;
    DataClassification = CustomerContent;
    ObsoleteState = Removed;
    ObsoleteReason = 'Removed';
    ObsoleteTag = '23.0';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; "Package No."; Code[20])
        {
            Caption = 'Package No.';
        }
        field(500; "Source Document"; Option)
        {
            Caption = 'Source Document';
            OptionCaption = ' ,Sales Order,,,Sales Return Order,Purchase Order,,,Purchase Return Order,Inbound Transfer,Outbound Transfer,Prod. Consumption,Prod. Output,Service Order,,,,,,,Assembly Consumption,Assembly Order,,,,,Advice,Package,Pack. Archive,Whse. Shipment,Whse. Receipt,Pst. Whse. Shipment,Pst. Whse. Receipt';
            OptionMembers = " ","Sales Order",,,"Sales Return Order","Purchase Order",,,"Purchase Return Order","Inbound Transfer","Outbound Transfer","Prod. Consumption","Prod. Output","Service Order",,,,,,,"Assembly Consumption","Assembly Order",,,,,Advice,Package,"Pack. Archive","Whse. Shipment","Whse. Receipt","Pst. Whse. Shipment","Pst. Whse. Receipt";
        }
        field(510; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            TableRelation = if ("Source Document" = const("Sales Order")) "Sales Header"."No." where("Document Type" = const(Order),
                                                                                                    "No." = field("Source No."))
            else
            if ("Source Document" = const("Sales Return Order")) "Sales Header"."No." where("Document Type" = const("Return Order"),
                                                                                                                                                                                        "No." = field("Source No."))
            else
            if ("Source Document" = const("Purchase Order")) "Purchase Header"."No." where("Document Type" = const(Order),
                                                                                                                                                                                                                                                                           "No." = field("Source No."))
            else
            if ("Source Document" = const("Purchase Return Order")) "Purchase Header"."No." where("Document Type" = const("Return Order"),
                                                                                                                                                                                                                                                                                                                                                                     "No." = field("Source No."))
            else
            if ("Source Document" = const("Inbound Transfer")) "Transfer Header"."No." where("No." = field("Source No."))
            else
            if ("Source Document" = const("Outbound Transfer")) "Transfer Header"."No." where("No." = field("Source No."))
            else
            if ("Source Document" = const(Package)) "BET FN Package Header"."No." where("No." = field("Source No."))
            else
            if ("Source Document" = const("Pack. Archive")) "BET FN Package Header Archive"."No." where("No." = field("Source No."));
        }
        field(1000; "Pack. Weight"; Decimal)
        {
            Caption = 'Package Weight';
            MinValue = 0;
        }
        field(1001; "Weight UoM"; Text[3])
        {
            Caption = 'Weight UoM';
        }
        field(1010; "Pack. Length"; Decimal)
        {
            Caption = 'Pack. Length';
            MinValue = 0;
        }
        field(1011; "Pack. Width"; Decimal)
        {
            Caption = 'Pack. Width';
            MinValue = 0;
        }
        field(1012; "Pack. Height"; Decimal)
        {
            Caption = 'Pack. Height';
            MinValue = 0;
        }
        field(1013; "Pack. Dim.  UoM"; Text[3])
        {
            Caption = 'Package Dimension  UoM';
        }
        field(1020; "Reference No."; Text[30])
        {
            Caption = 'Reference No.';
        }
        field(1021; "Reference No. 2"; Text[30])
        {
            Caption = 'Reference No. 2';
        }
        field(1030; "Parcel Content"; Text[30])
        {
            Caption = 'Parcel Content';
        }
        field(2020; "Request - Shipment Number"; Text[30])
        {
            Caption = 'Request - Shipment Number';
            Description = 'Rückgabe';
        }
        field(2021; "Request - Tracking-ID"; Text[30])
        {
            Caption = 'Request - Tracking-ID';
            Description = 'Rückgabe';
        }
        field(3000; "UPS Packaging Code"; Text[2])
        {
            Caption = 'UPS Packaging Code';
            Description = 'UPS';
        }
        field(3010; "UPS Package Descr."; Text[35])
        {
            Caption = 'UPS Package Description';
            Description = 'UPS';
        }
        field(3020; "UPS Large Package Indicator"; Boolean)
        {
            Caption = 'UPS Large Package Indicator';
            Description = 'UPS';
        }
        field(3030; "UPS Add. Handling Indicator"; Boolean)
        {
            Caption = 'UPS Additional Handling Indicator';
            Description = 'UPS';
        }
        field(9010; "Label Path"; Text[250])
        {
            Caption = 'Label Path';
            Description = 'Rückgabe';
        }
        field(9011; "Label Url"; Text[250])
        {
            Caption = 'Label Url';
            Description = 'Rückgabe';
        }
        field(9012; "Exp. Doc. Path"; Text[250])
        {
            Caption = 'Export Document Path';
            Description = 'Rückgabe';
        }
        field(9020; "Response - Shipment Number"; Text[30])
        {
            Caption = 'Response - Shipment Number';
            Description = 'Rückgabe';
        }
        field(9021; "Response - Tracking-ID"; Text[30])
        {
            Caption = 'Response - Tracking-ID';
            Description = 'Rückgabe';
        }
        field(9030; "Total Charge"; Decimal)
        {
            Caption = 'Total Charge';
            DecimalPlaces = 2 : 2;
            Description = 'Rückgabe';
        }
    }

    keys
    {
        key(Key1; "Entry No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

