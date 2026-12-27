# じゃんけんの選択肢を用意する
HANDS = ["グー", "チョキ", "パー", "戦わない"]
DIRECTIONS = ["上", "下", "左", "右"]

def get_choice(selects, message)
  selected = nil

  while selected.nil?
    puts message
    puts selects.map.with_index { |s, i| "#{i}(#{s})" }.join

    input = gets.chomp

    if input != "" && input.to_i.to_s == input && input.to_i >= 0 && selects[input.to_i]
      selected = input.to_i
    else
      puts "入力値が不正です。もう一度入力してください。"
    end
  end

  selected
end

call_before_selected = "じゃんけん..."
call_after_selected = "ホイ！"

# ゲームを繰り返す
loop do
  # 自分の手を入力する
    player_select = get_choice(HANDS, call_before_selected)

    if player_select == 3
      puts "ゲームを終了します。"
      break
    end

  # 相手の手をランダムに決める
    cpu_select = rand(3)

    puts call_after_selected
    puts "----------------"
    puts "あなた：#{HANDS[player_select]}を出しました"
    puts "相手：#{HANDS[cpu_select]}を出しました"
    puts "----------------"

  # じゃんけんの勝敗を判定する
  if player_select == cpu_select
  elsif (player_select == 0 && cpu_select == 1) ||
        (player_select == 1 && cpu_select == 2) ||
        (player_select == 2 && cpu_select == 0)
    player_win = true
  else
    player_win = false
  end

  # あいこならやり直す
  if player_select == cpu_select
    call_before_selected = "あいこで..."
    call_after_selected = "ショ！"
    next
  else
    call_before_selected = "じゃんけん..."
    call_after_selected = "ホイ！"
  end

  # あっち向いてホイをする
  player_direction = get_choice(DIRECTIONS, "あっち向いて～")
  cpu_direction = rand(4)

  puts "ホイ！"
  puts "----------------"
  puts "あなた：#{DIRECTIONS[player_direction]}"
  puts "相手：#{DIRECTIONS[cpu_direction]}"
  puts "----------------"

  # 勝負がついたら終了する
  if player_direction == cpu_direction
    if player_win
      puts "あなたの勝ち！"
    else
      puts "あなたの負け！"
    end
    break
  end


end