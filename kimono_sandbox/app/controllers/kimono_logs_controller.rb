class KimonoLogsController < ApplicationController
  before_action :require_login, except: [:index, :show]
  before_action :set_kimono_log, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user, only: [:edit, :update, :destroy]

  def index
    @kimono_logs = KimonoLog.includes(:user, :likes).order(created_at: :desc)
  end

  def show
  end

  def new
    @kimono_log = current_user.kimono_logs.build
  end

  def create
    @kimono_log = current_user.kimono_logs.build(kimono_log_params)

    if @kimono_log.save
      flash[:notice] = "着物ログを投稿しました"
      redirect_to @kimono_log
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @kimono_log.update(kimono_log_params)
      flash[:notice] = "着物ログを更新しました"
      redirect_to @kimono_log
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @kimono_log.destroy
    flash[:notice] = "着物ログを削除しました"
    redirect_to root_path
  end

  private

  def set_kimono_log
    @kimono_log = KimonoLog.find(params[:id])
  end

  def authorize_user
    unless @kimono_log.user == current_user
      flash[:alert] = "権限がありません"
      redirect_to root_path
    end
  end

  def kimono_log_params
    params.require(:kimono_log).permit(:title, :content, :kimono_type, :mobility, :reactions)
  end
end
