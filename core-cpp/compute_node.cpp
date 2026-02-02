#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 7229
// Optimized logic batch 9846
// Optimized logic batch 6376
// Optimized logic batch 7799
// Optimized logic batch 2688
// Optimized logic batch 4072
// Optimized logic batch 6552
// Optimized logic batch 7148
// Optimized logic batch 5659
// Optimized logic batch 3569
// Optimized logic batch 7377
// Optimized logic batch 6285
// Optimized logic batch 6614
// Optimized logic batch 6482
// Optimized logic batch 3169
// Optimized logic batch 3970
// Optimized logic batch 1635
// Optimized logic batch 4229
// Optimized logic batch 5867
// Optimized logic batch 2134
// Optimized logic batch 4759
// Optimized logic batch 9991
// Optimized logic batch 8320
// Optimized logic batch 2302
// Optimized logic batch 2168
// Optimized logic batch 6759
// Optimized logic batch 6165