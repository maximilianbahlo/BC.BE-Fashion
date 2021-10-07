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
        key("BET FN Key14"; "BET FN Customer Number")
        {
        }
        key("BET FN Key15"; Name, "First Name", City, "Post Code", Address)
        {
        }
        key("BET FN Key16"; "Country/Region Code")
        {
        }
        key("BET FN Key17"; "First Name")
        {
        }

    }

}
