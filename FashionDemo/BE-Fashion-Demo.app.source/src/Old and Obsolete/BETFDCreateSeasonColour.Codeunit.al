#pragma warning disable LC0015 // Obsolete codeunit
#pragma warning disable LC0011
#pragma warning disable AA0247
codeunit 5594475 "BET FD Create Season Colour"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#37634 Replaced by new demo data creation framework. (I did it better)';
    ObsoleteTag = '27.0';
    trigger OnRun()
    begin
        CreateSeasonColours();
    end;

    /// <summary>
    /// Creates BE=Fashion Demo season colours
    /// </summary>
    /// <param name="BETFNSeasonColour"></param>
    /// <param name="ItemNo"></param>
    /// <param name="ColourCode"></param>
    /// <param name="SeasonCode"></param>
    local procedure CreateSeasonColour(var BETFNSeasonColour: Record "BET FN Season Colour"; ItemNo: Code[20]; ColourCode: Code[35]; SeasonCode: Code[10])
    begin
        BETFNSeasonColour.Init();
        BETFNSeasonColour."Item No." := ItemNo;
        BETFNSeasonColour."Colour Code" := ColourCode;
        BETFNSeasonColour."Season Code" := SeasonCode;
        BETFNSeasonColour.Insert(true);
    end;

    /// <summary>
    /// Creates fashion season colours
    /// </summary>
    local procedure CreateSeasonColours()
    var
        BETFNSeasonColour: Record "BET FN Season Colour";
    begin
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '006', '21/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '012', '21/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '015', '21/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '006', '21/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '006', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '012', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '015', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0051644', '015', '21/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0015018', '012', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '0015018', '009', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, 'SHIRT GREEN LAW', '001', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, 'SHIRT GREEN LAW', '002', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, 'SHIRT GREEN LAW', '004', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, 'T-SHIRT CLASSIC', '001', '24/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, 'T-SHIRT CLASSIC', '002', '24/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, 'T-SHIRT CLASSIC', '004', '24/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000172', '001', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000172', '013', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000172', '038', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000172', '099', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000172', '019', '19/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '101-0053', '001', '25/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '101-0053', '003', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '101-0053', '002', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '101-0053', '121', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '101-0053', '333', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '108-0001', '001', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '108-0001', '019', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '201-0021', '001', '21/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '203-0048', '019', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '204-0020', '011', '10/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000003', '004', '10/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000003', '008', '10/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000060', '001', '25/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000060', '005', '25/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000060', '018', '25/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000121', '003', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000121', '004', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000122', '003', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000122', '004', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000142', '003', '23/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000142', '009', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000143', '003', '23/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000143', '009', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000156', '001', '24/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000156', '003', '24/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000156', '006', '24/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000168', '005', '24/0');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000168', '020', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '5000168', '020', '24/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '500140', '003', '23/2');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '500140', '009', '24/1');
        Clear(BETFNSeasonColour);
        CreateSeasonColour(BETFNSeasonColour, '141508', '012', '24/1');
    end;

}