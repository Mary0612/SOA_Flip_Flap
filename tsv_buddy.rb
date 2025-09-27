# frozen_string_literal: true

# Module that can be included (mixin) to take and output TSV data
module TsvBuddy
  private

  TAB = "\t"
  NEWLINE = "\n"
  def parse_str(string)
    lines = string.split(NEWLINE)
    [lines[0], lines[1...lines.length]]
  end

  public

  def take_tsv(tsv)
    header_str, data_str = parse_str(tsv)
    header = header_str.split(TAB)
    @data = data_str.map do |line|
      header.zip(line.split(TAB)).to_h
    end
  end

  def to_tsv
    header = @data[0].each_key.to_a.join(TAB)
    data = @data.map { |line| line.each_value.to_a.join(TAB) }
    "#{header}#{NEWLINE}#{data.join(NEWLINE)}#{NEWLINE}"
  end
end
