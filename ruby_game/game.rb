# frozen_string_literal: true

# じゃんけんの手（番号で管理）
hands = %w[グー チョキ パー]

# 方向（番号で管理）
directions = %w[上 下 左 右]


# =====================================
# 数字入力を安全に受け取るメソッド
# =====================================
def get_number_input(min, max, message)
  loop do
    puts message
    input = gets.to_i

    # 指定範囲内
    return input if (min..max).include?(input)

    puts "#{min}〜#{max}で入力してください"
  end
end


# =====================================
# ゲームループ
# =====================================
loop do
  # -------------------------
  # じゃんけん
  # -------------------------
  puts 'じゃんけん！'
  puts '1: グー  2: チョキ  3: パー'

  user_hand_num = get_number_input(1, 3, '数字を入力してください')
  user_hand = hands[user_hand_num - 1]

  computer_hand = hands.sample

  puts "あなた: #{user_hand}"
  puts "コンピュータ: #{computer_hand}"

  # あいこ判定
  if user_hand == computer_hand
    puts 'あいこ！もう一回'
    next
  end

  # 勝敗判定
  user_win =
    (user_hand == 'グー' && computer_hand == 'チョキ') ||
    (user_hand == 'チョキ' && computer_hand == 'パー') ||
    (user_hand == 'パー' && computer_hand == 'グー')


  # -------------------------
  # あっち向いてホイ
  # -------------------------
  puts 'あっち向いてホイ！'

  attacker = if user_win
               'あなた'
             else
               'コンピュータ'
             end

  puts "#{attacker}が指をさす番"

  puts '1: 上  2: 下  3: 左  4: 右'

  if attacker == 'あなた'
    user_dir_num = get_number_input(1, 4, '方向を選んでください')
    user_dir = directions[user_dir_num - 1]

    computer_dir = directions.sample
  else
    computer_dir = directions.sample

    user_dir_num = get_number_input(1, 4, '方向を選んでください')
    user_dir = directions[user_dir_num - 1]
  end

  puts "あなた: #{user_dir}"
  puts "コンピュータ: #{computer_dir}"

  # 勝敗判定
  if user_dir == computer_dir
    if attacker == 'あなた'
      puts 'あなたの勝ち！！'
    else
      puts 'あなたの負け！！'
    end
    break
  else
    puts 'セーフ！もう一度じゃんけん'
  end

  puts '-------------------'
end

puts 'ゲーム終了'
