tableextension 5232681 "Salesperson/Purchaser Ext" extends "Salesperson/Purchaser"
{
    fields
    {
        field(5079200; "First Name"; Text[30])
        {
            Caption = 'First Name';
            Description = 'FN';
        }
        field(5079201; "Purchaser Y/N"; Boolean)
        {
            Caption = 'Purchaser Y/N';
            Description = 'FN';
        }
        field(5079202; "Regular Branch"; Code[10])
        {
            Caption = 'Regular Branch';
            Description = 'FN';
            TableRelation = Location;
        }
        field(5079203; "Function"; Option)
        {
            Caption = 'Function';
            Description = 'FN';
            OptionCaption = ' ,Cashier,Salesperson,Purchaser,Store Manager,District Manager,Office Representative,Executive';
            OptionMembers = " ",Kassierer,"Verkäufer","Einkäufer",Filialleitung,Bezirksleiter,Innendienst,"Gesch.-Führung";
        }
    }
}
