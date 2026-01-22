class LikesController < ApplicationController
  before_action :require_login
  before_action :set_kimono_log

  def create
    @like = @kimono_log.likes.build(user: current_user)

    if @like.save
      respond_to do |format|
        format.html { redirect_to @kimono_log, notice: "LGTMしました" }
        format.turbo_stream
      end
    else
      redirect_to @kimono_log, alert: "LGTMできませんでした"
    end
  end

  def destroy
    @like = @kimono_log.likes.find_by(user: current_user)

    if @like&.destroy
      respond_to do |format|
        format.html { redirect_to @kimono_log, notice: "LGTMを取り消しました" }
        format.turbo_stream
      end
    else
      redirect_to @kimono_log, alert: "LGTMの取り消しに失敗しました"
    end
  end

  private

  def set_kimono_log
    @kimono_log = KimonoLog.find(params[:kimono_log_id])
  end
end
