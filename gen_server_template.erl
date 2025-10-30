-module(random_gen_server).
-behaviour(gen_server).

%% API
-export([start_link/0, stop/1, increment/1, decrement/1, get_value/1]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {value = 0}).

%%%===================================================================
%%% API
%%%===================================================================

start_link() ->
    gen_server:start_link(?MODULE, [], []).

stop(Pid) ->
    gen_server:stop(Pid).

increment(Pid) ->
    gen_server:call(Pid, increment).

decrement(Pid) ->
    gen_server:call(Pid, decrement).

get_value(Pid) ->
    gen_server:call(Pid, get_value).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init([]) ->
    {ok, #state{}}.

handle_call(increment, _From, State) ->
    NewState = State#state{value = State#state.value + 1},
    {reply, ok, NewState};

handle_call(decrement, _From, State) ->
    NewState = State#state{value = State#state.value - 1},
    {reply, ok, NewState};

handle_call(get_value, _From, State) ->
    {reply, State#state.value, State};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.