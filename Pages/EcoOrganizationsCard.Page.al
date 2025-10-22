page 50261 "Eco Organizations Card"
{
    PageType = Card;
    SourceTable = "Eco Organizations";
    Caption = 'Eco-Organization', comment = 'FRA="Fiche éco-organisation"';
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
