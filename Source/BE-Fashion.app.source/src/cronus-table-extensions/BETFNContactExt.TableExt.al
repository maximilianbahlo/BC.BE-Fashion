/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407849 "BET FN Contact Ext" extends Contact
{

    // beterna USC 12.07.18 Upgrade NAV 2018 CU05 - Anpassung notwendig
    // beterna CLI 05.08.19 Code-Isolierung: FN-Funktion SetNoMessage_FN gelöscht --> Funktionalität bereits durch Fkt. SetHideValidationDialog vorhanden

    fields
    {
        #region FN CRM
        field(5079203; "BET FN Salesperson"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Salesperson';
        }
        field(5079204; "BET FN Customer Number"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer No.';
            TableRelation = Customer;
        }
        field(5079205; "BET FN Turnover As Customer"; Decimal)
        {

            CalcFormula = Sum("Value Entry"."BET FN Realized Gs Sales Amt" WHERE("Source Type" = CONST(Customer),
                                                                                 "Source No." = FIELD("BET FN Customer Number"),
                                                                                 "Posting Date" = FIELD("Date Filter")));
            Caption = 'Turnover as Customer';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079206; "BET FN Webshop Contact"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Branch';
            ObsoleteState = Removed;
            ObsoleteReason = 'Replaced by type = BET FN BE-Fashion';
        }
        field(5079207; "BET FN Regular Branch"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Regular Branch';
            TableRelation = Location;
        }
        field(5079210; "BET FN Retail Actions"; Integer)
        {
            CalcFormula = Count("Segment Line" WHERE("Contact No." = FIELD("No.")));
            Caption = 'Retail Actions';
            Editable = false;
            FieldClass = FlowField;
        }
        #endregion FN CRM
    }

    keys
    {
        // Fashion Keys:  Name,First Name,City,Post Code,Address  => Contact Selection
        //                Country/Region Code  => Contact Selection
        //                First Name  => Contact Selection
        //                Customer No.  => Contact Selection
        // 
        // Alte FN-Keys:
        // key(Key13; Name, "First Name", City, "Post Code", Address)
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key14; "Country/Region Code")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key15; "First Name")
        // {
        //     MaintainSIFTIndex = false;
        // }
        // key(Key16; "Customer No.")
        // {
        //     MaintainSIFTIndex = false;
        // }
        key(Key1; "BET FN Customer Number")
        {
            MaintainSIFTIndex = false;
        }
    }

}
