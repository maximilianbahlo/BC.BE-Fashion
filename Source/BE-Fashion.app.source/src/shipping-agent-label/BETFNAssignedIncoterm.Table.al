/// <summary>
/// 
/// Modules: [shipping-agent-label]
/// </summary>
table 5232666 "BET FN Assigned Incoterm"
{
    Caption = 'Assigned International Commercial Term';
    DataClassification = CustomerContent;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '20.2';

    fields
    {
        field(10; "Ship. Method Code"; Code[10])
        {
            Caption = 'Shipment Method Code';
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "Shipment Method".Code;
        }
        field(20; Incoterm; Code[3])
        {
            Caption = 'Incoterm';
            DataClassification = CustomerContent;
            NotBlank = true;

            trigger OnValidate()
            begin
                if Description = '' then begin
                    case Incoterm of
                        'CFR':
                            Description := 'Kosten und Fracht (Cost And FReight)';
                        'CIF':
                            Description := 'Kosten, Versicherung und Fracht bis zum Bestimmungshafen (Cost Insurance Freight)';
                        'CIP':
                            Description := 'Fracht und Versicherung bezahlt bis (Carriage Insurance Paid)';
                        'CPT':
                            Description := 'Fracht bezahlt bis (Carriage Paid To)';
                        'DAF':
                            Description := 'frei Grenze (Delivered At Frontier)';
                        'DDP':
                            Description := 'frei verzollt (Delivered Duty Paid)';
                        'DDU':
                            Description := 'frei unverzollt (Delivered Duty Unpaid)';
                        'DAP':
                            Description := 'geliefert benannter Ort (Delivered At Place)';
                        'DEQ':
                            Description := 'frei ab Kai (Delivered Ex Quay), nur für Schiffstransporte';
                        'DES':
                            Description := 'frei ab Schiff (Delivered Ex Ship), nur für Schiffstransporte';
                        'EXW':
                            Description := 'ab Werk (EX Works)';
                        'FAS':
                            Description := 'frei längsseits Schiff (Free Alongside Ship)';
                        'FCA':
                            Description := 'frei Frachtführer (Free CArrier)';
                        'FOB':
                            Description := 'frei an Bord (Free On Board)';
                    end;
                end;
            end;
        }
        field(30; Description; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Ship. Method Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

