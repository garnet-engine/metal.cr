#import <Metal/Metal.h>
#include <stdatomic.h>
static atomic_int completions;
void *metal_spec_completed_block(void) {
  atomic_store(&completions, 0);
  return (__bridge_retained void *)[^(id<MTLCommandBuffer> command) {
    if (command.status == MTLCommandBufferStatusCompleted)
      atomic_fetch_add(&completions, 1);
  } copy];
}
int metal_spec_completions(void) { return atomic_load(&completions); }

static atomic_int destructions;
@interface MetalSpecLifetime : NSObject
@end
@implementation MetalSpecLifetime
- (void)dealloc { atomic_fetch_add(&destructions, 1); }
@end
void *metal_spec_lifetime_object(void) {
  return (__bridge_retained void *)[MetalSpecLifetime new];
}
int metal_spec_destructions(void) { return atomic_load(&destructions); }
