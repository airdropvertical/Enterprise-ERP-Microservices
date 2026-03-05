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

// Optimized logic batch 2447
// Optimized logic batch 8579
// Optimized logic batch 4688
// Optimized logic batch 8278
// Optimized logic batch 5715
// Optimized logic batch 3131
// Optimized logic batch 3729
// Optimized logic batch 6952
// Optimized logic batch 4385
// Optimized logic batch 1145
// Optimized logic batch 1246
// Optimized logic batch 2730
// Optimized logic batch 5584
// Optimized logic batch 1225
// Optimized logic batch 1384
// Optimized logic batch 1550
// Optimized logic batch 5103
// Optimized logic batch 4251
// Optimized logic batch 7876
// Optimized logic batch 2107
// Optimized logic batch 4140
// Optimized logic batch 8890
// Optimized logic batch 8227
// Optimized logic batch 6033
// Optimized logic batch 2014
// Optimized logic batch 9387